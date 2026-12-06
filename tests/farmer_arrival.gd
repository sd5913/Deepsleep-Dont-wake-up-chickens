extends SceneTree

var failures := 0

func _initialize() -> void:
	call_deferred("run")

func expect(value: bool, message: String) -> void:
	if not value:
		failures += 1
		push_error(message)

func run() -> void:
	var game: ArcadeGame = load("res://scenes/arcade/game.tscn").instantiate()
	game.free_stage_select = true # Explicit scenario access, independent of release defaults.
	game.profile = ArcadeProfile.new()
	game.profile.save_path = "user://farmer-arrival-test.json"
	game.profile.powerup_tutorials = [true,true,true]
	game.guards_enabled = false
	game.use_fixed_seed = true
	root.add_child(game)
	for map_index in range(1,5):
		game.begin_round(4,map_index)
		game.set_process(false)
		for hen in game.hens: hen.set_physics_process(false)
		for i in range(5): await process_frame
		game.player.concealed = true
		game.player.invulnerable = false
		game._reported_position = game.player.position
		game._spawn_farmer()
		var farmer := game.farmer
		var path := NavigationServer2D.map_get_path(game.world.get_world_2d().navigation_map,farmer.position,game.player.position,true)
		expect(not path.is_empty() and path[-1].distance_to(game.player.position) < 2,"Farmer entrance must connect to the player's reported position")
		for i in range(200): await physics_frame
		expect(is_instance_valid(farmer) and not farmer.leaving and farmer.approaching_report,"A distant arriving farmer must not abandon its report after three seconds")
		var arrived := false
		for i in range(1800):
			await physics_frame
			if not is_instance_valid(farmer): break
			if not farmer.approaching_report:
				arrived = true
				break
		expect(arrived,"Farmer must actually walk around cover to the reported area")
		if arrived:
			for i in range(190): await physics_frame
			expect(not is_instance_valid(farmer) or farmer.leaving,"After searching without sight, the three-second departure rule must still apply")
		game.abandon_round()
	game.queue_free()
	await process_frame
	DirAccess.remove_absolute("user://farmer-arrival-test.json")
	if failures == 0: print("PASS: four large-map entrances, actual navigation to report, arrival grace and unchanged three-second sight loss")
	quit(1 if failures else 0)
