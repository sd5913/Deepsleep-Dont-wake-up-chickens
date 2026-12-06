extends SceneTree

var failures := 0

func _initialize() -> void:
	call_deferred("run")

func expect(value: bool, message: String) -> void:
	if value: return
	failures += 1
	push_error(message)

func run() -> void:
	var game = load("res://scenes/arcade/game.tscn").instantiate()
	game.free_stage_select = true # Explicit scenario access, independent of release defaults.
	game.profile = ArcadeProfile.new()
	game.profile.save_path = "user://browser-performance-test.json"
	game.profile.browser_key = "browser-performance-test"
	game.profile.powerup_tutorials = [true,true,true]
	game.guards_enabled = false
	game.use_fixed_seed = true
	root.add_child(game)
	await process_frame
	game.begin_round(4,4)
	game.set_process(false)
	for hen in game.hens: hen.set_physics_process(false)
	for egg in game.eggs: egg.queue_free()
	game.eggs.clear()
	var origin: Vector2 = game.world.free_point(40,true)
	for attempt in range(1000):
		if game.world.is_free(origin+Vector2(12,0),12,true) and game.world.is_free(origin+Vector2(20,0),12,true): break
		origin = game.world.free_point(40,true)
	game.player.position = origin
	game._spawn_egg_at(origin,false)
	game._spawn_egg_at(origin+Vector2(12,0),true)
	game._spawn_egg_at(origin+Vector2(20,0),false)
	game.eggs.back().has_snake = true
	for i in range(400): game._spawn_egg_at(game.world.free_point(26,true),false)
	# Large-population feedback must agree with the public reach/cover test,
	# including gold and hidden eggs, before and after player movement.
	for point in [origin,game.world.free_point(24,true)]:
		game.player.position = point
		game._update_pickup_feedback(point)
		for egg in game.eggs:
			expect(is_equal_approx(egg.modulate.a,1.0 if game.can_collect_point(egg.position) else 0.68),"Population optimization must preserve reach/cover feedback")
	game.player.position = origin
	game._absorb_nearby_items()
	expect(game.collected > 0,"Ordinary resources still absorb in the large population")
	expect(game.eggs.any(func(egg): return egg.golden) and game.eggs.any(func(egg): return egg.has_snake),"Gold and snake eggs still require clicks")
	expect(ThemeSprites.item_material(1) == ThemeSprites.item_material(1),"Identical item themes can share render state")
	expect(ThemeSprites.item_material(1) != ThemeSprites.item_material(2),"Different themes must keep distinct shader uniforms")
	var audio: Node = game.audio
	audio.music_enabled = false
	audio._process(0.016)
	expect(audio.music.stream_paused,"Music can still be muted")
	audio.music_enabled = true
	audio._process(0.016)
	expect(not audio.music.stream_paused,"Music can still resume")
	if OS.has_feature("web"):
		JavaScriptBridge.eval("window.__audioCopies=0;window.__oldCreateBuffer=BaseAudioContext.prototype.createBuffer;BaseAudioContext.prototype.createBuffer=function(...args){window.__audioCopies++;return window.__oldCreateBuffer.apply(this,args)}")
	for i in range(120): audio._process(0.016)
	if OS.has_feature("web"):
		expect(int(JavaScriptBridge.eval("window.__audioCopies")) == 0,"Steady music must not allocate a new browser audio buffer on each frame")
		JavaScriptBridge.eval("BaseAudioContext.prototype.createBuffer=window.__oldCreateBuffer")
	game.abandon_round()
	game.queue_free()
	await process_frame
	DirAccess.remove_absolute("user://browser-performance-test.json")
	if failures == 0: print("PASS: dense pickup feedback, special-item rules, theme isolation and steady Web audio")
	if OS.has_feature("web"):
		print("BROWSER_REGRESSION_DONE ",failures)
		paused = true
	else:
		quit(1 if failures else 0)
