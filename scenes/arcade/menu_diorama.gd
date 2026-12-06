extends Control
# Reuse game art: four small scenes, no simulation, navigation or extra image downloads.
var theme_index := 0
var clock := 0.0
var animal: Node2D
func _ready() -> void:
 mouse_filter = Control.MOUSE_FILTER_IGNORE
 clip_contents = true
 texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
 var props: Array = [[0,4],[5,0],[1,2],[3,7]][theme_index]
 for i in range(2):
  var prop := FarmProps.sprite(props[i],size.x*(0.68 if i == 0 else 0.48))
  prop.position = Vector2(size.x*(0.3 if i == 0 else 0.8),size.y*(0.56 if i == 0 else 0.73))
  add_child(prop)
 if theme_index == 0:
  animal = CoopCharacterArt.new()
  animal.character = 2
  animal.sprite_height = size.y*0.4
 else:
  animal = load("res://scenes/arcade/animal_art.gd").new()
  animal.theme_index = theme_index
  animal.scale = Vector2.ONE*size.y*0.4/42.0
 animal.position = Vector2(size.x*0.55,size.y*0.83)
 add_child(animal)
func _process(delta: float) -> void:
 if not is_visible_in_tree(): return
 clock += delta
 if is_instance_valid(animal):
  animal.position.y = size.y*0.83 + sin(clock*2.0)*1.5
func _draw() -> void:
 var sky: Color = [Color("25364e"),Color("314b46"),Color("183f40"),Color("304b46")][theme_index]
 var soil: Color = [Color("8e6335"),Color("617447"),Color("3d624b"),Color("546d3b")][theme_index]
 draw_rect(Rect2(Vector2.ZERO,size),sky)
 draw_circle(Vector2(size.x*0.81,size.y*0.18),size.y*0.075,Color("f6deb0"))
 draw_rect(Rect2(0,size.y*0.6,size.x,size.y*0.4),soil)
 for i in range(22):
  var p := Vector2(fposmod(i*53.0,size.x),size.y*0.67+fposmod(i*19.0,size.y*0.3))
  draw_rect(Rect2(p,Vector2(5,2)),soil.lightened(0.12))
