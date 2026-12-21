@tool
extends Node2D

## Quadro de horários provisório, desenhado em pixels. Trocar por arte quando houver.

func _draw() -> void:
	var frame := Rect2(-12, -9, 24, 18)
	draw_rect(frame.grow(1), Color("2a1610"))
	draw_rect(frame, Color("b8893c"))
	draw_rect(frame.grow(-1), Color("1f3a30"))
	var y := -6.0
	for i in 5:
		var w := 14.0 if i % 2 == 0 else 11.0
		draw_rect(Rect2(-9, y, w, 1), Color("e9dfc4"))
		draw_rect(Rect2(7, y, 3, 1), Color("e9dfc4"))
		y += 3.0
	# A linha riscada à mão (03:17).
	draw_line(Vector2(-10, -0.5), Vector2(10, 1.5), Color("c0392b"), 1.0)
