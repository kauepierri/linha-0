extends CanvasLayer

## Inventário do jogo inteiro (autoload "Inventory").
## add_item("mala", "Mala", icone) guarda; remove_item("mala") tira. Os itens aparecem no canto da tela.

signal changed

var items: Array[Dictionary] = []
var _row: HBoxContainer


func _ready() -> void:
	layer = 19
	_row = HBoxContainer.new()
	_row.position = Vector2(8, 336)
	_row.add_theme_constant_override("separation", 4)
	add_child(_row)


func add_item(id: String, title: String, icon: Texture2D) -> void:
	if has_item(id):
		return
	items.append({"id": id, "title": title, "icon": icon})
	_refresh()
	changed.emit()


func remove_item(id: String) -> void:
	items = items.filter(func(i: Dictionary) -> bool: return i["id"] != id)
	_refresh()
	changed.emit()


## Esvazia tudo para uma partida nova.
func clear() -> void:
	items.clear()
	_refresh()
	changed.emit()


func has_item(id: String) -> bool:
	return items.any(func(i: Dictionary) -> bool: return i["id"] == id)


func _refresh() -> void:
	for child in _row.get_children():
		child.queue_free()
	for item in items:
		var slot := Panel.new()
		slot.custom_minimum_size = Vector2(20, 20)
		var style := StyleBoxFlat.new()
		style.bg_color = Color(0.08, 0.05, 0.06, 0.7)
		style.border_color = Color("b8893c")
		style.set_border_width_all(1)
		style.set_corner_radius_all(3)
		slot.add_theme_stylebox_override("panel", style)
		slot.tooltip_text = item["title"]
		var icon := TextureRect.new()
		icon.texture = item["icon"]
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.position = Vector2(2, 2)
		icon.size = Vector2(16, 16)
		slot.add_child(icon)
		_row.add_child(slot)
