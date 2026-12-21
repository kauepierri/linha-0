extends Area2D

## Área contextual simples para assentos e objetos examináveis.

@export var title := "Objeto"
@export var verb := "Examinar"
@export_multiline var response_text := ""
@export var finish_segment := false
## Direção para onde Pierre precisa estar olhando (0, 0 = qualquer uma). Ex.: (0, -1) = para cima.
@export var face_direction := Vector2.ZERO


func _ready() -> void:
	add_to_group("interactable")
	collision_layer = 2
	collision_mask = 0
	monitoring = true
	monitorable = true


func get_prompt_text() -> String:
	return "E  ·  %s  %s" % [verb, title]


func interact() -> String:
	return response_text
