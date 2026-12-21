extends Node2D

const PLATFORM_ART := preload("res://assets/Estação Abandonada sob a Lua Nova.png")
const PLAYER := preload("res://scenes/game/player.tscn")
const INTERACTABLE := preload("res://scripts/game/interactable.gd")
const MAIN_MENU := "res://scenes/main/main_menu.tscn"
const HUD_SCRIPT := preload("res://scripts/game/interaction_hud.gd")

var _player: CharacterBody2D
var _hud: Node2D


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_add_wall(Vector2(320, 68), Vector2(640, 136))
	_add_wall(Vector2(320, 318), Vector2(640, 116))
	_add_wall(Vector2(14, 180), Vector2(28, 360))
	_add_wall(Vector2(638, 180), Vector2(24, 360))
	_add_wall(Vector2(125, 175), Vector2(64, 30))
	_add_wall(Vector2(455, 197), Vector2(76, 25))
	_add_wall(Vector2(542, 222), Vector2(66, 33))
	_add_wall(Vector2(599, 230), Vector2(20, 14))
	_add_wall(Vector2(444, 150), Vector2(14, 18))
	_add_point(Vector2(444, 156), "Sinal ferroviário", "O sinal está apagado. Os trilhos estão vazios.")
	_add_point(Vector2(88, 151), "Quadro de avisos", "Os papéis estão úmidos e quase ilegíveis.")
	_add_point(Vector2(296, 142), "Entrada da estação", "O saguão está escuro.")
	_player = PLAYER.instantiate() as CharacterBody2D
	_player.position = Vector2(315, 211)
	_player.interaction_requested.connect(_on_interaction)
	add_child(_player)
	_hud = HUD_SCRIPT.new()
	add_child(_hud)
	_hud.call("setup", _player)
	await _show_arrival()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("cancel"):
		get_tree().change_scene_to_file(MAIN_MENU)


func _draw() -> void:
	draw_texture_rect(PLATFORM_ART, Rect2(0, 0, 640, 360), false)


func _show_arrival() -> void:
	var ui := CanvasLayer.new()
	add_child(ui)
	var black := ColorRect.new()
	black.color = Color.BLACK
	black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	black.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ui.add_child(black)
	create_tween().tween_property(black, "modulate:a", 0.0, 0.65)
	await _player.wake_up()
	black.queue_free()

	var title := _add_label(ui, "LINHA 0", Rect2(0, 36, 640, 48), 37)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.modulate.a = 0.0
	var title_fade := create_tween()
	title_fade.tween_property(title, "modulate:a", 1.0, 0.55)
	title_fade.tween_interval(2.0)
	title_fade.tween_property(title, "modulate:a", 0.0, 0.55)
	title_fade.tween_callback(title.queue_free)
	_hud.call("say", "Onde... onde está o trem?", 4.0)
	var esc := _add_label(ui, "ESC  ·  Menu", Rect2(560, 340, 76, 16), 10)
	esc.add_theme_color_override("font_outline_color", Color("1c1014"))
	esc.add_theme_constant_override("outline_size", 4)


func _on_interaction(target: Area2D) -> void:
	_hud.call("say", str(target.call("interact")))


func _add_label(parent: Node, text: String, area: Rect2, font_size: int) -> Label:
	var label := Label.new()
	label.text = text
	label.position = area.position
	label.size = area.size
	label.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", Color("eee4d5"))
	parent.add_child(label)
	return label


func _add_wall(center: Vector2, size: Vector2) -> void:
	var body := StaticBody2D.new()
	body.position = center
	_add_shape(body, size)
	add_child(body)


func _add_point(center: Vector2, title: String, response: String) -> void:
	var point := Area2D.new()
	point.set_script(INTERACTABLE)
	point.position = center
	point.set("title", title)
	point.set("verb", "Examinar")
	point.set("response_text", response)
	_add_shape(point, Vector2(34, 30))
	add_child(point)


func _add_shape(parent: CollisionObject2D, size: Vector2) -> void:
	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = size
	collision.shape = shape
	parent.add_child(collision)
