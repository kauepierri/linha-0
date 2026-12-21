extends Node2D

## Balão de fala sobre o Pierre e indicador "E" sobre o objeto que ele pode usar.
## Coloque este nó na cena e chame setup(pierre). Depois use say("texto").

const BUBBLE_WIDTH_CHARS := 30
const TRIANGLE_RANGE := 60.0

var _player: CharacterBody2D
var _bubble: Panel
var _bubble_text: Label
var _tail: Polygon2D
var _bubble_seconds := 0.0
var _marker: Node2D
var _marker_verb: Label
var _time := 0.0
var _target_rect := Rect2()


func _ready() -> void:
	z_index = 50
	_build()


func setup(player: CharacterBody2D) -> void:
	_player = player


## Mostra uma fala de Pierre por alguns segundos.
func say(text: String, seconds := 3.5) -> void:
	_bubble_text.text = _wrap(text)
	_bubble.size = Vector2.ZERO
	_bubble.size = _bubble_text.get_minimum_size() + Vector2(10, 6)
	_bubble.visible = true
	_tail.visible = true
	_bubble_seconds = seconds


func _process(delta: float) -> void:
	if _player == null:
		return
	_time += delta
	if _bubble_seconds > 0.0:
		_bubble_seconds -= delta
		if _bubble_seconds <= 0.0:
			_bubble.visible = false
			_tail.visible = false
	var head := _player.global_position + Vector2(0, -float(_player.get("sprite_height")) - 2.0)
	var view := get_canvas_transform().affine_inverse() * get_viewport_rect()
	var left := clampf(head.x - _bubble.size.x / 2.0, view.position.x + 2.0, view.end.x - 2.0 - _bubble.size.x)
	_bubble.position = Vector2(roundf(left), roundf(head.y - _bubble.size.y - 5.0))
	_tail.position = head.round() + Vector2(0, -5)

	var target: Area2D = _player.call("get_current_interactable") if _player.is_physics_processing() else null
	_marker.visible = target != null
	_target_rect = _area_rect(target) if target != null else Rect2()
	_marker.visible = _marker.visible and not _bubble.visible
	if target != null:
		_marker_verb.text = str(target.get("verb"))
		# "E" e a ação ao lado do triângulo do alvo.
		var tip := _triangle_tip(_target_rect)
		_marker.position = tip + Vector2(20, 2)
	queue_redraw()


func _draw() -> void:
	if _player == null:
		return
	# Triângulo pequeno e preenchido acima de cada objeto usável, só quando Pierre está perto.
	for node in get_tree().get_nodes_in_group("interactable"):
		var area := node as Area2D
		if area == null or not area.is_visible_in_tree() or _player.is_ancestor_of(area):
			continue
		var rect := _area_rect(area)
		var tip := _triangle_tip(rect)
		var distance := tip.distance_to(_player.global_position)
		if distance > TRIANGLE_RANGE:
			continue
		var is_target := rect == _target_rect
		var alpha := clampf((TRIANGLE_RANGE - distance) / 20.0, 0.0, 1.0) * (1.0 if is_target else 0.55)
		_draw_triangle(tip + Vector2(0, sin(_time * 3.0) * 1.0), alpha)


func _triangle_tip(rect: Rect2) -> Vector2:
	return Vector2(roundf(rect.get_center().x), roundf(rect.position.y - 3.0))


func _draw_triangle(tip: Vector2, alpha: float) -> void:
	var outline := PackedVector2Array([tip + Vector2(-4.5, -5), tip + Vector2(4.5, -5), tip + Vector2(0, 1)])
	var fill := PackedVector2Array([tip + Vector2(-3, -4), tip + Vector2(3, -4), tip])
	draw_colored_polygon(outline, Color(0.12, 0.06, 0.05, 0.7 * alpha))
	draw_colored_polygon(fill, Color(0.96, 0.84, 0.55, alpha))


func _area_rect(area: Area2D) -> Rect2:
	var shape_node := area.get_node_or_null("Shape") as CollisionShape2D
	if shape_node == null or not shape_node.shape is RectangleShape2D:
		return Rect2(area.global_position - Vector2(8, 8), Vector2(16, 16))
	var half := (shape_node.shape as RectangleShape2D).size / 2.0
	var a := shape_node.global_transform * -half
	var b := shape_node.global_transform * half
	return Rect2(a, b - a).abs()


func _wrap(text: String) -> String:
	var lines: PackedStringArray = []
	var line := ""
	for word in text.split(" "):
		if line.length() + word.length() + 1 > BUBBLE_WIDTH_CHARS and not line.is_empty():
			lines.append(line)
			line = word
		else:
			line = word if line.is_empty() else line + " " + word
	lines.append(line)
	return "\n".join(lines)


func _build() -> void:
	_bubble = Panel.new()
	var style := StyleBoxFlat.new()
	style.bg_color = Color("f6ecd6")
	style.border_color = Color("3a2418")
	style.set_border_width_all(1)
	style.set_corner_radius_all(4)
	_bubble.add_theme_stylebox_override("panel", style)
	_bubble.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_bubble.visible = false
	add_child(_bubble)
	_bubble_text = Label.new()
	_bubble_text.position = Vector2(5, 3)
	_bubble_text.add_theme_font_size_override("font_size", 9)
	_bubble_text.add_theme_color_override("font_color", Color("2e1c14"))
	_bubble_text.add_theme_constant_override("line_spacing", -2)
	_bubble.add_child(_bubble_text)
	_tail = Polygon2D.new()
	_tail.polygon = PackedVector2Array([Vector2(-3, -1), Vector2(3, -1), Vector2(0, 3)])
	_tail.color = Color("f6ecd6")
	_tail.visible = false
	add_child(_tail)

	_marker = Node2D.new()
	_marker.visible = false
	add_child(_marker)
	var key := Panel.new()
	var key_style := StyleBoxFlat.new()
	key_style.bg_color = Color("ffe398")
	key_style.border_color = Color("3a2418")
	key_style.set_border_width_all(1)
	key_style.set_corner_radius_all(2)
	key.add_theme_stylebox_override("panel", key_style)
	key.position = Vector2(-14, -12)
	key.size = Vector2(12, 12)
	key.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_marker.add_child(key)
	var letter := Label.new()
	letter.text = "E"
	letter.position = Vector2(0, -1)
	letter.size = Vector2(12, 12)
	letter.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	letter.add_theme_font_size_override("font_size", 9)
	letter.add_theme_color_override("font_color", Color("2e1c14"))
	key.add_child(letter)
	_marker_verb = Label.new()
	_marker_verb.position = Vector2(0, -13)
	_marker_verb.size = Vector2(100, 12)
	_marker_verb.add_theme_font_size_override("font_size", 9)
	_marker_verb.add_theme_color_override("font_color", Color("fff4d8"))
	_marker_verb.add_theme_color_override("font_outline_color", Color("1c1014"))
	_marker_verb.add_theme_constant_override("outline_size", 3)
	_marker.add_child(_marker_verb)
