extends SceneTree

var failures := 0

func _initialize() -> void:
	call_deferred("run")

func expect(value: bool, message: String) -> void:
	if not value:
		failures += 1
		push_error(message)

func clear_items(game: ArcadeGame) -> void:
	for egg in game.eggs: egg.queue_free()
	game.eggs.clear()

func run() -> void:
	var game: ArcadeGame = load("res://scenes/arcade/game.tscn").instantiate()
	game.free_stage_select = true # Explicit scenario access, independent of release defaults.
	game.profile = ArcadeProfile.new()
	game.profile.save_path = "user://auto-absorb-test.json"
	game.profile.powerup_tutorials = [true,true,true]
	game.guards_enabled = false
	game.use_fixed_seed = true
	root.add_child(game)
	for i in range(3): await physics_frame
	for map_index in range(1,5):
		game.begin_round(1,map_index)
		game.set_process(false)
		for hen in game.hens: hen.set_physics_process(false)
		clear_items(game)
		var origin := game.world.free_point(24,true)
		for attempt in range(1000):
			if game.world.step_clear(origin,origin+Vector2(100,0)): break
			origin = game.world.free_point(24,true)
		game.player.position = origin
		game._spawn_egg_at(origin+Vector2(30,0),false)
		game._spawn_egg_at(origin+Vector2(45,0),true)
		game._spawn_egg_at(origin+Vector2(55,0),false)
		game.eggs.back().has_snake = true
		game._spawn_egg_at(origin+Vector2(88,0),false)
		paused = true
		game._absorb_nearby_items()
		expect(game.collected == 0,"Pause must prevent absorption")
		paused = false
		game._process(0.01)
		expect(game.collected == 1 and game.score == 1,"Normal frame processing must absorb an ordinary item without a click in every theme")
		expect(game.eggs.size() == 3 and game.snakes.is_empty(),"Gold, snake and out-of-range items must remain")
		game._absorb_nearby_items()
		expect(game.collected == 1,"Repeated frames must not award the same item twice")
		game.profile.upgrades[0] = 5
		game._absorb_nearby_items()
		expect(game.collected == 2,"Purchased range upgrades must apply to automatic absorption")
		clear_items(game)
		var cover: Rect2 = game.world.solids[0]
		game.player.position = cover.position+Vector2(-24,24)
		var blocked := cover.position+Vector2(24,-24)
		game._spawn_egg_at(blocked,false)
		game._absorb_nearby_items()
		expect(game.eggs.size() == 1,"Cover must block absorption inside the radius")
		var before := game.collected
		clear_items(game)
		game.player.position = origin
		game._spawn_egg_at(origin+Vector2(30,0),false)
		game.powerups.active[0] = 6.0
		game.score = 0
		game.chain = 11
		game._absorb_nearby_items()
		expect(game.score == 4 and game.chain == 12,"Automatic rewards must combine combo and double badge")
		game.running = false
		game._spawn_egg_at(origin+Vector2(40,0),false)
		game._absorb_nearby_items()
		expect(game.collected == before+1 and game.eggs.size() == 1,"Menus and ended rounds must not absorb")
		game.abandon_round()
	game.queue_free()
	await process_frame
	DirAccess.remove_absolute("user://auto-absorb-test.json")
	if failures == 0: print("PASS: automatic ordinary pickup, four themes, range upgrades, cover, pause, special exclusions, combo and double rewards")
	quit(1 if failures else 0)
