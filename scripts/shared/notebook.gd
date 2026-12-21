extends CanvasLayer

## Caderno do Viajante. Guarda as anotações do jogo inteiro (autoload "Notebook").
## Pistas essenciais entram sozinhas com Notebook.add_note(). Tab ou C abre e fecha.

signal note_added(note: Dictionary)

var notes: Array[Dictionary] = []
var _panel: Control
var _list: Label
var _toast: Label
var _toast_tween: Tween


func _ready() -> void:
	layer = 20
	process_mode = Node.PROCESS_MODE_ALWAYS
	_build_ui()


func add_note(id: String, title: String, text: String, essential := true) -> bool:
	if has_note(id):
		return false
	var note := {"id": id, "title": title, "text": text, "essential": essential}
	notes.append(note)
	note_added.emit(note)
	_show_toast("Anotado no caderno  ·  Tab")
	_refresh()
	return true


## Apaga as anotações para uma partida nova.
func clear() -> void:
	notes.clear()
	if _toast_tween != null:
		_toast_tween.kill()
	_toast.modulate.a = 0.0
	_refresh()


func has_note(id: String) -> bool:
	return notes.any(func(n: Dictionary) -> bool: return n["id"] == id)


func is_open() -> bool:
	return _panel.visible


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("notebook") or (is_open() and event.is_action_pressed("cancel")):
		get_viewport().set_input_as_handled()
		_panel.visible = not _panel.visible
		get_tree().paused = _panel.visible


func _refresh() -> void:
	if notes.is_empty():
		_list.text = "Nenhuma anotação ainda."
		return
	var lines: PackedStringArray = []
	for note in notes:
		lines.append(("★ " if note["essential"] else "· ") + "%s\n   %s" % [note["title"], note["text"]])
	_list.text = "\n\n".join(lines)


func _show_toast(text: String) -> void:
	_toast.text = text
	if _toast_tween != null:
		_toast_tween.kill()
	_toast.modulate.a = 1.0
	_toast_tween = create_tween()
	_toast_tween.tween_interval(2.2)
	_toast_tween.tween_property(_toast, "modulate:a", 0.0, 0.5)


func _build_ui() -> void:
	_toast = Label.new()
	_toast.position = Vector2(440, 8)
	_toast.size = Vector2(192, 18)
	_toast.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_toast.add_theme_font_size_override("font_size", 11)
	_toast.add_theme_color_override("font_color", Color("ffe49a"))
	_toast.add_theme_color_override("font_outline_color", Color("100b13"))
	_toast.add_theme_constant_override("outline_size", 4)
	_toast.modulate.a = 0.0
	add_child(_toast)

	_panel = Panel.new()
	_panel.position = Vector2(110, 30)
	_panel.size = Vector2(420, 290)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("efe2c6")
	style.border_color = Color("6b4a2f")
	style.set_border_width_all(3)
	style.set_corner_radius_all(4)
	_panel.add_theme_stylebox_override("panel", style)
	_panel.visible = false
	add_child(_panel)
	var heading := Label.new()
	heading.text = "CADERNO DO VIAJANTE"
	heading.position = Vector2(20, 14)
	heading.size = Vector2(380, 24)
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 16)
	heading.add_theme_color_override("font_color", Color("4a2f1c"))
	_panel.add_child(heading)
	_list = Label.new()
	_list.position = Vector2(24, 50)
	_list.size = Vector2(372, 210)
	_list.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_list.add_theme_font_size_override("font_size", 12)
	_list.add_theme_color_override("font_color", Color("2e2118"))
	_panel.add_child(_list)
	var footer := Label.new()
	footer.text = "★ pista importante  ·  Tab fecha"
	footer.position = Vector2(20, 264)
	footer.size = Vector2(380, 18)
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_font_size_override("font_size", 10)
	footer.add_theme_color_override("font_color", Color("6b4a2f"))
	_panel.add_child(footer)
	_refresh()
