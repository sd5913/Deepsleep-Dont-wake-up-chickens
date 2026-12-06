extends SceneTree

const ACTIONS := ["move_left","move_right","move_up","move_down"]
var failures := 0

func _initialize() -> void:
	call_deferred("run")

func move(direction: Vector2) -> void:
	for action in ACTIONS: Input.action_release(action)
	if direction.x < -0.12: Input.action_press("move_left",absf(direction.x))
	if direction.x > 0.12: Input.action_press("move_right",absf(direction.x))
	if direction.y < -0.12: Input.action_press("move_up",absf(direction.y))
	if direction.y > 0.12: Input.action_press("move_down",absf(direction.y))

func run() -> void:
	var game: ArcadeGame = load("res://scenes/arcade/game.tscn").instantiate()
	game.free_stage_select = true # Explicit scenario access, independent of release defaults.
	game.profile = ArcadeProfile.new()
	game.profile.save_path = "user://pacing-playtest-only.json"
	game.profile.powerup_tutorials = [true,true,true]
	game.use_fixed_seed = true
	root.add_child(game)
	await process_frame
	for scenario in [[1,1],[2,1],[3,1],[4,1],[1,4],[4,4]]:
		game.begin_round(scenario[1],scenario[0])
		var distance := 0.0
		var previous := game.player.position
		var path := PackedVector2Array()
		var path_index := 0
		var detected_frames := 0
		var farmer_frames := 0
		var sectors := {}
		var frames := 0
		var target := Vector2.INF
		while game.running and frames < 3700:
			if frames%30 == 0 or game.player.position.distance_to(target) < 45:
				var nearest := INF
				target = Vector2.INF
				for egg in game.eggs:
					if egg.golden or egg.has_snake: continue
					var cost := game.player.position.distance_squared_to(egg.position)
					if cost < nearest:
						nearest = cost
						target = egg.position
				if target != Vector2.INF:
					path = NavigationServer2D.map_get_path(game.world.get_world_2d().navigation_map,game.player.position,target,true)
					path_index = 0
			while path_index < path.size() and game.player.position.distance_to(path[path_index]) < 12:
				path_index += 1
			move((path[path_index]-game.player.position).normalized() if path_index < path.size() else Vector2.ZERO)
			await physics_frame
			distance += game.player.position.distance_to(previous)
			previous = game.player.position
			detected_frames += 1 if game._was_seen else 0
			farmer_frames += 1 if is_instance_valid(game.farmer) and not game.farmer.leaving else 0
			sectors[game.world.patrol_sector(game.player.position)] = true
			frames += 1
		move(Vector2.ZERO)
		print("PACING ",JSON.stringify({"map":scenario[0],"room":scenario[1],"elapsed":snappedf(60.0-game.time_left,0.1),"score":game.score,"collected":game.collected,"travel":roundi(distance),"regions":sectors.size(),"seen_seconds":snappedf(detected_frames/60.0,0.1),"farmer_seconds":snappedf(farmer_frames/60.0,0.1),"caught":game.last_result.get("caught",false)}))
		if game.collected == 0 or game.running:
			failures += 1
			push_error("Scripted movement must collect resources and reach a bounded round outcome")
		game.abandon_round()
	game.queue_free()
	await process_frame
	DirAccess.remove_absolute("user://pacing-playtest-only.json")
	if failures == 0: print("PASS: scripted four-theme collection playthroughs and two large-map finales")
	quit(1 if failures else 0)
