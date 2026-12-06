extends SceneTree

var failures := 0

func _initialize() -> void:
	call_deferred("run")

func expect(value: bool, message: String) -> void:
	if not value:
		failures += 1
		push_error(message)

func tick(frames: int) -> void:
	for i in range(frames): await process_frame

func run() -> void:
	root.size = Vector2i(960,540)
	var game: ArcadeGame = load("res://scenes/arcade/game.tscn").instantiate()
	game.free_stage_select = true # Explicit scenario access, independent of release defaults.
	game.profile = ArcadeProfile.new()
	game.profile.save_path = "user://screen-coordinates-test.json"
	game.profile.powerup_tutorials = [true,true,true]
	game.guards_enabled = false
	game.use_fixed_seed = true
	root.add_child(game)
	await tick(3)
	game.begin_round(4,4)
	game.set_process(false)
	for hen in game.hens: hen.set_physics_process(false)
	for egg in game.eggs: egg.queue_free()
	game.eggs.clear()
	var fixed_score := game.ui.score_title.global_position
	var fixed_clock := game.ui.time_label.global_position
	var fixed_pause := game.ui.pause_button.global_position
	game.chain = 5
	game.powerups.active[0] = 6
	for sector in range(4):
		game.player.position = game.world.patrol_point(sector)
		game.camera.reset_smoothing()
		game.camera.force_update_scroll()
		game._update_hud()
		await tick(2)
		var feet := game._world_to_ui(game.player.global_position)
		expect(game.ui.combo_anchor.position.distance_to(feet) < 155,"Combo must follow the camera-transformed player")
		expect(game.ui.powerup_bar.position.distance_to(feet) < 140,"Powerup timers must stay near the player")
		expect(game.ui.score_title.global_position == fixed_score and game.ui.time_label.global_position == fixed_clock and game.ui.pause_button.global_position == fixed_pause,"HUD controls must stay fixed during camera travel")
		game._spawn_egg_at(game.player.position,true)
		var golden: ArcadeEgg = game.eggs.back()
		var event := InputEventMouseButton.new()
		event.button_index = MOUSE_BUTTON_LEFT
		event.pressed = true
		event.position = game.world.get_global_transform_with_canvas()*golden.position
		game._unhandled_input(event)
		expect(not game.eggs.has(golden),"Viewport clicks must select gold correctly in every camera quadrant")
		game._spawn_egg_at(game.player.position,false)
		game.eggs.back().has_snake = true
		var snakes_before := game.snakes.size()
		game._unhandled_input(event)
		expect(game.snakes.size() == snakes_before+1,"Transformed clicks must release hidden snake eggs")
		for snake in game.snakes: snake.set_physics_process(false)
		var nest: ArcadeNest = game.nests[sector]
		game.player.position = nest.position+Vector2(0,20)
		game.camera.reset_smoothing()
		game.camera.force_update_scroll()
		var stock := nest.stock
		event.position = game.world.get_global_transform_with_canvas()*nest.position
		game._unhandled_input(event)
		expect(nest.stock == stock-1,"Resource patch clicks must retain world-space targeting after camera travel")
	game.player.position = game.world.arena_size*0.5
	game.camera.reset_smoothing()
	game.camera.force_update_scroll()
	game.player.position.x += 150
	await tick(4)
	var smoothed_feet := game._world_to_ui(game.player.global_position)
	expect(absf(game.ui.combo_anchor.position.x-clampf(smoothed_feet.x,125,835)) < 0.1,"Local feedback must use the current smoothed camera, without a frame of lag")
	game._spawn_farmer()
	game.farmer.set_physics_process(false)
	for direction in [Vector2.UP,Vector2.DOWN,Vector2.LEFT,Vector2.RIGHT,Vector2(1,-1).normalized()]:
		game.farmer.position = game.player.position+direction*1200
		game._update_screen_feedback()
		expect(game.ui.farmer_indicator.visible,"Offscreen farmer must show an edge indicator")
		expect(game.ui.farmer_indicator.direction.dot(direction) > 0.99,"Indicator must point towards the farmer")
		expect(Rect2(20,78,920,385).has_point(game.ui.farmer_indicator.position),"Indicator must stay inside the HUD-safe screen boundary")
	game.farmer.position = game.player.position+Vector2(100,0)
	game._update_screen_feedback()
	expect(not game.ui.farmer_indicator.visible,"Visible farmer must not show an offscreen warning")
	game.farmer.position = game.player.position+Vector2(1000,0)
	game._update_screen_feedback()
	game.toggle_pause()
	expect(not game.ui.farmer_indicator.visible,"Pause must immediately clear the edge warning")
	game.toggle_pause()
	game._update_screen_feedback()
	expect(game.ui.farmer_indicator.visible,"Resume must restore a relevant warning")
	game.farmer.leaving = true
	game._update_screen_feedback()
	expect(not game.ui.farmer_indicator.visible,"Leaving farmers must clear the edge warning")
	game.farmer.leaving = false
	game.finish_round()
	expect(not game.ui.farmer_indicator.visible,"Settlement must clear the edge warning")
	var style := game.ui.toast_panel.get_theme_stylebox("panel") as StyleBoxFlat
	expect(game.ui.toast_panel.size == Vector2(440,36) and style.bg_color.a < 0.6,"Toasts must retain compact translucent styling")
	game.queue_free()
	await tick(2)
	DirAccess.remove_absolute("user://screen-coordinates-test.json")
	if failures == 0: print("PASS: world/viewport/UI conversion, gold clicks, fixed HUD, local feedback, directional farmer warning and lifecycle cleanup")
	quit(1 if failures else 0)
