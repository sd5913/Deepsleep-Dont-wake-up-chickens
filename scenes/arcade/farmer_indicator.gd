extends Control

var direction := Vector2.UP

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	size = Vector2(36,36)

func _draw() -> void:
	var center := size*0.5
	draw_circle(center,18,Color(0.04,0.08,0.13,0.75))
	draw_arc(center,18,0,TAU,24,Color("ffcb87"),1.5)
	var side := direction.orthogonal()
	var points := PackedVector2Array([center+direction*13,center-direction*8+side*8,center-direction*4,center-direction*8-side*8])
	draw_colored_polygon(points,Color("ffad70"))
