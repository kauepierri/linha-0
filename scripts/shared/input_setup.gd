extends Node

## Centraliza os controles para que todas as cenas usem os mesmos atalhos.

func _ready() -> void:
	_add_action(&"move_left", [KEY_A, KEY_LEFT])
	_add_action(&"move_right", [KEY_D, KEY_RIGHT])
	_add_action(&"move_up", [KEY_W, KEY_UP])
	_add_action(&"move_down", [KEY_S, KEY_DOWN])
	_add_action(&"interact", [KEY_E])
	_add_action(&"advance", [KEY_ENTER, KEY_SPACE])
	_add_action(&"cancel", [KEY_ESCAPE])
	_add_action(&"notebook", [KEY_TAB, KEY_C])


func _add_action(action_name: StringName, keys: Array[int]) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	for key_code: int in keys:
		var event := InputEventKey.new()
		event.keycode = key_code
		if not InputMap.action_has_event(action_name, event):
			InputMap.action_add_event(action_name, event)
