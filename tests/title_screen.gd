extends SceneTree
var failures := 0
func _initialize() -> void: call_deferred("run")
func expect(ok: bool, message: String) -> void:
 if not ok:
  failures += 1
  push_error(message)
func run() -> void:
 root.size = Vector2i(960,540)
 var game = load("res://scenes/arcade/game.tscn").instantiate()
 game.profile = ArcadeProfile.new()
 game.profile.save_path = "user://title-screen-test.json"
 game.profile.powerup_tutorials = [true,true,true]
 root.add_child(game)
 for i in range(8): await process_frame
 expect(game.ui.language == "en" and game.ui.primary_button.text == "PRESS START","Fresh startup must default to English")
 expect(not game.free_stage_select and not game.profile.free_selection,"Production defaults must require sequential progression")
 for child in game.ui.overlay.get_children():
  if child is Button and child.text == "中文":
   child.pressed.emit()
   break
 expect(game.ui.language == "zh" and game.ui.primary_button.text == "开始游戏","Chinese is available after selecting the language button")
 for child in game.ui.overlay.get_children():
  if child is Button and child.text == "English":
   child.pressed.emit()
   break
 expect(game.ui.language == "en" and game.ui.primary_button.text == "PRESS START","Language button must switch back to English")
 expect(game.ui.overlay.visible and game.ui.primary_button.text == game.ui.tr2("开始游戏","PRESS START"),"Title is shown first")
 expect(not game.running and not game.transitioning,"Title does not start a round")
 expect(not game.ui.hud_root.visible,"Title hides HUD")
 game.ui.primary_button.pressed.emit()
 await process_frame
 expect(game.ui.overlay.visible and game.ui.map_buttons.size() == 4 and game.ui.room_buttons.is_empty(),"Start opens map selection")
 expect(not game.running and not game.transitioning,"Selecting a level is still required")
 expect(not game.ui.map_buttons[0].disabled and game.ui.map_buttons.slice(1).all(func(button): return button.disabled),"Fresh profiles must only open the coop")
 game.ui.map_buttons[0].pressed.emit()
 await process_frame
 expect(game.ui.room_buttons.size()==4 and game.ui.menu_page == "ready","Choosing a map opens four rooms")
 expect(not game.ui.room_buttons[0].disabled and game.ui.room_buttons.slice(1).all(func(button): return button.disabled),"Only room 1-1 must initially be playable")
 game.begin_round(2,1)
 expect(not game.running,"Direct starts must not bypass a locked room")
 game.begin_round(1,2)
 expect(not game.running,"Direct starts must not bypass a locked map")
 game.begin_round(1,1)
 expect(game.running and not game.ui.overlay.visible,"Round starts after selection")
 game.toggle_pause()
 expect(game.ui.overlay.visible,"Pause is independent of title")
 game.toggle_pause()
 game.finish_round()
 expect(game.ui.overlay.visible,"Settlement opens results")
 expect(game.last_result.get("map") == 1 and game.last_result.get("level") == 1,"Settlement retains played map and room")
 game.ui.primary_button.pressed.emit()
 expect(game.last_result.is_empty(),"Results button returns to menu")
 expect(game.profile.unlocked == 2 and not game.ui.room_buttons[1].disabled and game.ui.room_buttons[2].disabled,"Clearing 1-1 must open 1-2 without opening 1-3")
 game.ui.language = "en"
 game.ui.show_title(game.profile)
 await process_frame
 expect(game.ui.primary_button.text == "PRESS START","English title")
 game.queue_free()
 await process_frame
 if failures == 0: print("PASS: title-first startup, start-to-selection, maps/rooms, direct round start, pause/result, language")
 quit(1 if failures else 0)
