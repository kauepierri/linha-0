@tool
extends Node2D

## Losango que indica o assento livre. Mova o nó no editor para reposicionar.

@export var fill_color := Color("331829"):
	set(value):
		fill_color = value
		queue_redraw()
@export var border_color := Color("ffe398"):
	set(value):
		border_color = value
		queue_redraw()


func _draw() -> void:
	var diamond := PackedVector2Array([Vector2(0, -6), Vector2(6, 0), Vector2(0, 6), Vector2(-6, 0)])
	draw_colored_polygon(diamond, fill_color)
	draw_polyline(PackedVector2Array([diamond[0], diamond[1], diamond[2], diamond[3], diamond[0]]), border_color, 2.0)
