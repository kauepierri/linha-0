extends Control

const STORY_SCENE := "res://scenes/story/comic_player.tscn"

var _start_button: Button


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	# Ainda não há salvamento: voltar ao menu encerra a partida e limpa itens e anotações.
	Inventory.clear()
	Notebook.clear()
	_build_menu()
	_start_button.grab_focus()


func _build_menu() -> void:
	var background := ColorRect.new()
	background.color = Color("211d35")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	var frame := Panel.new()
	frame.position = Vector2(125, 32)
	frame.size = Vector2(390, 296)
	var frame_style := StyleBoxFlat.new()
	frame_style.bg_color = Color("29243d")
	frame_style.border_color = Color("a9805b")
	frame_style.set_border_width_all(2)
	frame_style.set_corner_radius_all(4)
	frame.add_theme_stylebox_override("panel", frame_style)
	add_child(frame)

	var menu := VBoxContainer.new()
	menu.position = Vector2(150, 50)
	menu.size = Vector2(340, 260)
	menu.add_theme_constant_override("separation", 8)
	add_child(menu)

	var studio := Label.new()
	studio.text = "GRIMO JOGOS  ·  PROTÓTIPO"
	studio.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	studio.add_theme_color_override("font_color", Color("e5d3b7"))
	studio.add_theme_font_size_override("font_size", 13)
	menu.add_child(studio)

	var title := Label.new()
	title.text = "LINHA 0"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_color_override("font_color", Color("f1ab72"))
	title.add_theme_font_size_override("font_size", 42)
	menu.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "Uma aventura de exploração e mistério"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_color_override("font_color", Color("d2c5bb"))
	subtitle.add_theme_font_size_override("font_size", 15)
	menu.add_child(subtitle)

	var spacer := Control.new()
	spacer.custom_minimum_size.y = 8
	menu.add_child(spacer)

	_start_button = _make_button("NOVO JOGO")
	_start_button.pressed.connect(_start_game)
	menu.add_child(_start_button)

	var quit_button := _make_button("SAIR")
	quit_button.pressed.connect(get_tree().quit)
	menu.add_child(quit_button)

	var controls := Label.new()
	controls.text = "WASD / setas para mover  ·  E para interagir"
	controls.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	controls.add_theme_color_override("font_color", Color("a69cb7"))
	controls.add_theme_font_size_override("font_size", 11)
	menu.add_child(controls)


func _make_button(label: String) -> Button:
	var button := Button.new()
	button.text = label
	button.custom_minimum_size = Vector2(240, 36)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.add_theme_font_size_override("font_size", 15)
	button.add_theme_color_override("font_color", Color("211d35"))
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("e5d3b7")
	normal.set_corner_radius_all(3)
	button.add_theme_stylebox_override("normal", normal)
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("f1ab72")
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("focus", hover)
	return button


func _start_game() -> void:
	get_tree().change_scene_to_file(STORY_SCENE)
