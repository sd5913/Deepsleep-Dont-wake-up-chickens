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

func expect_inside(game: ArcadeGame) -> void:
	var center := game.camera.get_screen_center_position()
	var half_view := game.get_viewport_rect().size*0.5/game.camera.zoom
	expect(center.x-half_view.x >= -0.1 and center.y-half_view.y >= -0.1,"Camera must not expose the top/left outside the map")
	expect(center.x+half_view.x <= game.world.arena_size.x+0.1 and center.y+half_view.y <= game.world.arena_size.y+0.1,"Camera must not expose the bottom/right outside the map")

func run() -> void:
	root.size = Vector2i(960,540)
	var game: ArcadeGame = load("res://scenes/arcade/game.tscn").instantiate()
	game.free_stage_select = true # Explicit scenario access, independent of release defaults.
	game.profile = ArcadeProfile.new()
	game.profile.save_path = "user://camera-follow-test.json"
	game.profile.powerup_tutorials = [true,true,true]
	game.guards_enabled = false
	game.use_fixed_seed = true
	root.add_child(game)
	await tick(3)
	var persistent_camera := game.camera
	for map_index in range(1,5):
		for room in range(1,5):
			game.begin_round(room,map_index)
			game.set_process(false)
			game.player.movement_locked = true
			expect(game.camera == persistent_camera and game.camera.get_parent() == game.player,"Rebuilding stages must preserve and reattach the camera")
			expect(game.camera.zoom == Vector2.ONE,"Every map and stage must retain the same zoom")
			var expected := Vector2(1920,1080)*(1.0+(room-1)*0.2)
			expect(game.world.arena_size.is_equal_approx(expected),"Stage dimensions must match the enlarged finite world")
			for corner in [Vector2.ONE*20,Vector2(game.world.arena_size.x-20,20),game.world.arena_size-Vector2.ONE*20,Vector2(20,game.world.arena_size.y-20)]:
				game.player.position = corner
				game.camera.reset_smoothing()
				game.camera.force_update_scroll()
				expect_inside(game)
				game._start_shake(4.0,0.28)
				for i in range(15):
					game._update_shake(0.016)
					game.camera.force_update_scroll()
					expect_inside(game)
				game._reset_shake()
			game.player.position = game.world.arena_size*0.5
			game.camera.reset_smoothing()
			game.camera.force_update_scroll()
			var before := game.camera.get_screen_center_position()
			game.player.position += Vector2(150,0)
			await tick(4)
			var after := game.camera.get_screen_center_position()
			expect(after.x > before.x and after.x < game.player.position.x,"Camera must smoothly approach the moving player")
			expect_inside(game)
			game.abandon_round()
	game.queue_free()
	await tick(2)
	DirAccess.remove_absolute("user://camera-follow-test.json")
	if failures == 0: print("PASS: sixteen large maps, fixed zoom, persistent smooth follow and bounded edges including shake")
	quit(1 if failures else 0)
