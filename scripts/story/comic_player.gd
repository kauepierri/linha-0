extends Control

## Leitor reutilizável de quadrinhos. Conteúdo e sequência ficam em um JSON separado.

@export_file("*.json") var sequence_path := "res://data/story/prologue.json"

const REFLECTION_SHADER := preload("res://resources/shared/window_reflections.gdshader")

var _pages: Array[Dictionary] = []
var _next_scene := ""
var _page_index := 0
var _busy := false
var _image: TextureRect
var _fallback: Control
var _caption: Label
var _counter: Label
var _advance_button: Button
var _transition: ColorRect
var _reflections: TextureRect
var _glow: TextureRect
var _reflection_tween: Tween
var _glow_tween: Tween


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	_build_interface()
	_load_sequence()
	_show_page()


func _unhandled_input(event: InputEvent) -> void:
	if _busy:
		return
	if event.is_action_pressed("advance"):
		get_viewport().set_input_as_handled()
		_advance()


func _build_interface() -> void:
	var background := ColorRect.new()
	background.color = Color("211d35")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)

	_image = TextureRect.new()
	_image.position = Vector2(40, 12)
	_image.size = Vector2(560, 315)
	_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	_image.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	add_child(_image)

	_reflections = _create_effect_layer()
	var reflection_material := ShaderMaterial.new()
	reflection_material.shader = REFLECTION_SHADER
	_reflections.material = reflection_material
	_glow = _create_effect_layer()

	_fallback = Control.new()
	_fallback.position = _image.position
	_fallback.size = _image.size
	_fallback.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fallback.visible = false
	add_child(_fallback)
	var fallback_background := ColorRect.new()
	fallback_background.color = Color("45466c")
	fallback_background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fallback_background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_fallback.add_child(fallback_background)
	var placeholder := Label.new()
	placeholder.name = "PlaceholderLabel"
	placeholder.text = "ARTE NARRATIVA PENDENTE"
	placeholder.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	placeholder.position = Vector2(-180, -16)
	placeholder.size = Vector2(360, 32)
	placeholder.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	placeholder.add_theme_font_size_override("font_size", 18)
	placeholder.add_theme_color_override("font_color", Color("e5d3b7"))
	_fallback.add_child(placeholder)

	_caption = Label.new()
	_caption.position = Vector2(32, 331)
	_caption.size = Vector2(450, 23)
	_caption.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_caption.add_theme_color_override("font_color", Color("e5d3b7"))
	_caption.add_theme_font_size_override("font_size", 13)
	add_child(_caption)

	_counter = Label.new()
	_counter.position = Vector2(456, 331)
	_counter.size = Vector2(50, 23)
	_counter.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_counter.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_counter.add_theme_color_override("font_color", Color("a69cb7"))
	_counter.add_theme_font_size_override("font_size", 11)
	add_child(_counter)

	_advance_button = Button.new()
	_advance_button.text = "AVANÇAR  ›"
	_advance_button.position = Vector2(514, 329)
	_advance_button.size = Vector2(94, 27)
	_advance_button.add_theme_font_size_override("font_size", 12)
	_advance_button.pressed.connect(_advance)
	add_child(_advance_button)

	_transition = ColorRect.new()
	_transition.color = Color.BLACK
	_transition.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_transition.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_transition.modulate.a = 0.0
	add_child(_transition)


func _create_effect_layer() -> TextureRect:
	var layer := TextureRect.new()
	layer.position = _image.position
	layer.size = _image.size
	layer.expand_mode = _image.expand_mode
	layer.stretch_mode = _image.stretch_mode
	layer.texture_filter = _image.texture_filter
	layer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.hide()
	add_child(layer)
	return layer


func _start_effect(layer: TextureRect, image_path: String, low: float, high: float, rise: float, fall: float) -> Tween:
	layer.texture = null
	layer.hide()
	if not _image.visible or image_path.is_empty() or not ResourceLoader.exists(image_path):
		return null
	layer.texture = load(image_path) as Texture2D
	if layer.texture == null or layer.texture.get_size() != _image.texture.get_size():
		push_warning("A camada precisa ter as mesmas dimensões da ilustração: %s" % image_path)
		layer.texture = null
		return null
	layer.modulate.a = low
	layer.show()
	var pulse := create_tween().set_loops().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	pulse.tween_property(layer, "modulate:a", high, rise)
	pulse.tween_property(layer, "modulate:a", low, fall)
	return pulse


func _load_sequence() -> void:
	if not FileAccess.file_exists(sequence_path):
		push_error("Sequência de quadrinhos não encontrada: %s" % sequence_path)
		return
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(sequence_path))
	if not parsed is Dictionary:
		push_error("O arquivo da sequência precisa conter um objeto JSON.")
		return
	_next_scene = str(parsed.get("next_scene", ""))
	var source_pages: Variant = parsed.get("pages", [])
	if source_pages is Array:
		for page: Variant in source_pages:
			if page is Dictionary:
				_pages.append(page)
	if _pages.is_empty():
		push_error("A sequência não contém quadrinhos.")


func _show_page() -> void:
	if _pages.is_empty() or _page_index >= _pages.size():
		return
	var page := _pages[_page_index]
	var image_path := str(page.get("image_path", ""))
	if not image_path.is_empty() and ResourceLoader.exists(image_path):
		_image.texture = load(image_path) as Texture2D
		_image.visible = _image.texture != null
		_fallback.visible = not _image.visible
	else:
		_image.texture = null
		_image.visible = false
		_fallback.visible = true
		var placeholder_label := _fallback.get_node("PlaceholderLabel") as Label
		placeholder_label.text = "ARTE NARRATIVA PENDENTE\n" + image_path.get_file()
	_caption.text = str(page.get("caption", ""))
	_counter.text = "%02d / %02d" % [_page_index + 1, _pages.size()]
	_advance_button.text = "AVANÇAR  ›" if _page_index < _pages.size() - 1 else "INICIAR  ›"
	if _page_index == _pages.size() - 1:
		_advance_button.text = str(page.get("advance_label", _advance_button.text))

	if _reflection_tween != null:
		_reflection_tween.kill()
	if _glow_tween != null:
		_glow_tween.kill()
	_reflection_tween = _start_effect(_reflections, str(page.get("reflection_path", "")), 0.20, 0.62, 0.75, 1.10)
	_glow_tween = _start_effect(_glow, str(page.get("glow_path", "")), 0.14, 0.48, 1.25, 1.55)


func _advance() -> void:
	if _busy:
		return
	_busy = true
	var fade_out := create_tween()
	fade_out.tween_property(_transition, "modulate:a", 1.0, 0.18)
	await fade_out.finished
	_page_index += 1
	if _page_index < _pages.size():
		_show_page()
		var fade_in := create_tween()
		fade_in.tween_property(_transition, "modulate:a", 0.0, 0.18)
		await fade_in.finished
		_busy = false
		return
	if _next_scene.is_empty() or not ResourceLoader.exists(_next_scene):
		push_error("A cena seguinte não foi definida ou não existe: %s" % _next_scene)
		_busy = false
		return
	get_tree().change_scene_to_file(_next_scene)
