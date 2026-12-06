extends SceneTree

var failures := 0

func _initialize() -> void:
	call_deferred("run")

func expect(value: bool, message: String) -> void:
	if not value:
		failures += 1
		push_error(message)

func reachable(game: ArcadeGame, point: Vector2, tolerance := 2.0) -> bool:
	var path := NavigationServer2D.map_get_path(game.world.get_world_2d().navigation_map,game.player.position,point,true)
	# Navigation outlines are rasterized; allow two world pixels at their edges.
	return not path.is_empty() and path[-1].distance_to(point) < tolerance

func run() -> void:
	var game: ArcadeGame = load("res://scenes/arcade/game.tscn").instantiate()
	game.free_stage_select = true # Explicit scenario access, independent of release defaults.
	game.profile = ArcadeProfile.new()
	game.profile.save_path = "user://world-density-test.json"
	game.profile.powerup_tutorials = [true,true,true]
	game.guards_enabled = false
	game.use_fixed_seed = true
	root.add_child(game)
	for seed_value in [7,17,43]:
		game.fixed_seed = seed_value
		for map_index in range(1,5):
			for room in range(1,5):
				game.begin_round(room,map_index)
				game.set_process(false)
				for hen in game.hens: hen.set_physics_process(false)
				for i in range(5): await process_frame
				var settings := game.stage_settings
				expect(game.world.solids.size() == int(settings.covers),"Every world must place the configured cover population")
				expect(game.nests.size() == int(settings.nests),"Every world must place the configured resource patches")
				expect(game.hens.size() == int(settings.animals),"Every world must place its area-scaled animal population")
				expect(game.eggs.size() >= int(settings.ground_initial)*0.9,"Opening ground stock must meet its area-scaled target")
				var sectors := {}
				for nest in game.nests:
					expect(reachable(game,nest.position),"Every resource patch must be reachable from spawn")
					sectors[game.world.patrol_sector(nest.position)] = true
				expect(sectors.size() == 4,"Resource patches must cover all four map regions")
				for hen in game.hens:
					expect(hen.position.distance_to(game.player.position) >= settings.vision+100.0-0.1,"Opening animals must not see into the player spawn")
					expect(reachable(game,hen.position),"Every initial animal must stand on reachable navigation")
				for egg in game.eggs:
					expect(reachable(game,egg.position,14.0),"Every initial ground resource must be reachable")
				for drop in game.powerups.drops:
					expect(reachable(game,drop.position),"Every powerup must be reachable")
				for sector in range(4):
					var point := game.world.patrol_point(sector)
					expect(point != Vector2.INF and reachable(game,point),"Each main map region must connect to player spawn")
				for cover in game.world.solids:
					expect(not cover.grow(100).has_point(game.player.position),"Covers must leave a safe opening around player spawn")
				game.abandon_round()
	game.queue_free()
	await process_frame
	DirAccess.remove_absolute("user://world-density-test.json")
	if failures == 0: print("PASS: 48 seeded worlds, area populations, four-region coverage, safe spawn and navigation to resources, animals and powerups")
	quit(1 if failures else 0)
