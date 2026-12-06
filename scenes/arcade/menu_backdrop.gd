extends Control
# A static farm backdrop and a handful of decorative sprites, not a running world.
func _ready() -> void:
 mouse_filter = Control.MOUSE_FILTER_IGNORE
 texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
 var art := TextureRect.new()
 art.texture = ArcadeUISkin.TITLE_BACKGROUND
 art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
 art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
 art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 art.mouse_filter = Control.MOUSE_FILTER_IGNORE
 add_child(art)
 var shade := ColorRect.new()
 shade.color = Color(0.02,0.07,0.1,0.35)
 shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
 add_child(shade)
 for i in range(4):
  var prop := FarmProps.sprite([1,5,3,2][i],100)
  prop.position = Vector2([36,82,885,934][i],[475,535,536,475][i])
  add_child(prop)
