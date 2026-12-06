extends SceneTree

# The same seeded workload runs natively or as a preloaded Web test script.
# No production flags, saved progress or combat rules are changed by this test.
func _initialize() -> void:
	call_deferred("run")

func sample_method(target: Object, method: StringName, arguments: Array, count := 150) -> float:
	var start := Time.get_ticks_usec()
	for i in range(count): target.callv(method,arguments)
	return (Time.get_ticks_usec()-start)/float(count)

func run() -> void:
	var game = load("res://scenes/arcade/game.tscn").instantiate()
	game.free_stage_select = true # Explicit scenario access, independent of release defaults.
	game.profile = ArcadeProfile.new()
	game.profile.save_path = "user://performance-test-only.json"
	game.profile.browser_key = "performance-test-only"
	game.profile.powerup_tutorials = [true,true,true]
	game.use_fixed_seed = true
	game.fixed_seed = 7
	game.guards_enabled = false
	root.add_child(game)
	await process_frame
	for map_index in range(1,5):
		game.begin_round(4,map_index)
		for i in range(45): await process_frame
		var frames: Array[float] = []
		var previous := Time.get_ticks_usec()
		for i in range(240):
			# Repeatable motion, with all animals still running offscreen.
			Input.action_release("move_left")
			Input.action_release("move_right")
			Input.action_press("move_right" if (i/60)%2 == 0 else "move_left")
			await process_frame
			var now := Time.get_ticks_usec()
			frames.append((now-previous)/1000.0)
			previous = now
		Input.action_release("move_left")
		Input.action_release("move_right")
		frames.sort()
		var result := {"map":map_index,"room":4,"frames":frames.size(),"frame_median_ms":frames[120],"frame_p95_ms":frames[228],"items":game.eggs.size(),"animals":game.hens.size()}
		result["feedback_us"] = sample_method(game,&"_update_pickup_feedback",[game.player.position])
		result["hud_us"] = sample_method(game,&"_update_hud",[])
		result["absorb_us"] = sample_method(game,&"_absorb_nearby_items",[])
		print("PERFORMANCE ",JSON.stringify(result))
		game.abandon_round()
	game.queue_free()
	await process_frame
	DirAccess.remove_absolute("user://performance-test-only.json")
	print("PERFORMANCE_DONE")
	# Keep the Web engine alive so shutdown allocator messages cannot be
	# mistaken for errors during play. The browser harness owns its test tab.
	if OS.has_feature("web"):
		paused = true
	else:
		quit()
