extends SceneTree
func _initialize(): call_deferred("run")
func run():
 root.size = Vector2i(1280,720)
 var game = load("res://scenes/arcade/game.tscn").instantiate()
 game.free_stage_select = true # Explicit scenario access, independent of release defaults.
 game.profile = ArcadeProfile.new()
 game.profile.save_path = "user://menu-preview-only.json"
 root.add_child(game)
 await process_frame
 game.ui.language = "zh"
 game._open_stage_select()
 for page in ["maps","ready","upgrades","help","restart"]:
  game.ui._menu_navigate(page)
  for i in range(3): await process_frame
  assert(is_instance_valid(game.ui.primary_button))
 game.ui._menu_navigate("maps")
 game.ui.map_buttons[1].pressed.emit()
 assert(game.selected_map == 2 and game.ui.menu_page == "ready")
 game.ui.room_buttons[2].pressed.emit()
 assert(game.selected_level == 3)
 game.ui._menu_navigate("upgrades")
 for button in game.ui.room_buttons:
  assert(button.disabled and button.focus_mode == Control.FOCUS_NONE)
 game.profile.coins = 100
 game.ui._menu_navigate("upgrades")
 game.ui.upgrade_buttons[0].pressed.emit()
 assert(game.ui.menu_page == "upgrades" and game.profile.upgrades[0] == 1)
 game.ui._menu_navigate("maps")
 game.ui.menu_back()
 assert(game.ui.menu_page == "title")
 game.ui.request_quit()
 var dialog: ConfirmationDialog
 for child in game.ui.get_children():
  if child is ConfirmationDialog: dialog = child
 assert(dialog != null and dialog.visible)
 dialog.canceled.emit()
 await process_frame
 assert(is_instance_valid(game))
 print("PASS menu navigation, room selection, upgrade persistence and cancelable quit")
 game.queue_free()
 await process_frame
 quit()
