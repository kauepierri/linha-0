@tool
extends CharacterBody2D

## Pierre. @tool faz o desenho aparecer também no editor, no tamanho real.

signal interaction_requested(target: Area2D)

const MOVE_SPEED := 105.0
const HEAD_HEIGHT := 138.0
const FEET_Y := 7.0
const WALK_SHEET := preload("res://assets/sprites/Folha de sprites de caminhada do Pierre.png")
const WAKE_SHEET := preload("res://assets/Pierre_ Levantando-se em Quatro Quadros.png")
# Poses recortadas por direção: frente, esquerda, direita e costas.
const WALK_FRAMES := [
	[Rect2(100, 31, 146, 261), Rect2(411, 31, 151, 260), Rect2(725, 31, 148, 259), Rect2(1036, 31, 151, 260)],
	[Rect2(96, 335, 136, 261), Rect2(411, 335, 141, 261), Rect2(724, 335, 141, 261), Rect2(1037, 336, 142, 261)],
	[Rect2(100, 645, 139, 263), Rect2(408, 645, 144, 260), Rect2(725, 645, 142, 264), Rect2(1038, 645, 145, 260)],
	[Rect2(100, 961, 142, 262), Rect2(407, 961, 149, 262), Rect2(725, 962, 140, 261), Rect2(1036, 962, 152, 261)],
]
const WAKE_FRAMES := [
	Rect2(62, 345, 428, 250), Rect2(645, 247, 372, 334),
	Rect2(1233, 186, 268, 394), Rect2(1771, 101, 241, 458),
]

## Altura do Pierre em pixels de tela. Ajuste no Inspector de cada cena.
## Folhas extras (carregando mala, com café): grade 4x4 normalizada em assets/game/sprites.
## Linhas: frente, esquerda, direita, costas. Colunas: passos.
const POSE_CELL := Vector2(260, 300)
const POSE_FOOT := 294.0
const POSE_HEIGHT := 262.0
## Linha do pescoço na célula: acima dela, o rosto vem sempre do quadro parado (sem "careta" ao andar).
const POSE_NECK := 130.0

## Objeto na mão, desenhado por cima da caminhada normal: "", "mala" ou "cafe".
## Assim o Pierre é sempre o mesmo desenho, com ou sem objeto.
const LUGGAGE_ICON := preload("res://assets/game/mala.png")
var carry_item := "":
	set(value):
		carry_item = value
		queue_redraw()

## Quando preenchido, Pierre usa esta folha no lugar da caminhada normal.
var pose_sheet: Texture2D = null:
	set(value):
		pose_sheet = value
		queue_redraw()

@export_range(24.0, 96.0, 1.0) var sprite_height := 38.0:
	set(value):
		sprite_height = value
		queue_redraw()

@onready var interaction_area: Area2D = $InteractionArea

var facing := Vector2.DOWN
## Multiplicador de velocidade (ex.: 0.7 carregando a mala).
var speed_scale := 1.0
var _walk_time := 0.0
var _wake_frame := -1


func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST


func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	var horizontal := Input.get_axis("move_left", "move_right")
	var vertical := Input.get_axis("move_up", "move_down")
	if absf(horizontal) > absf(vertical):
		facing = Vector2(signf(horizontal), 0.0)
		velocity = Vector2(horizontal * MOVE_SPEED * speed_scale, 0.0)
	elif not is_zero_approx(vertical):
		facing = Vector2(0.0, signf(vertical))
		velocity = Vector2(0.0, vertical * MOVE_SPEED * speed_scale)
	else:
		velocity = Vector2.ZERO

	interaction_area.position = facing * 14.0
	move_and_slide()
	_walk_time = fmod(_walk_time + delta, 0.48) if get_real_velocity().length_squared() > 1.0 else 0.0
	queue_redraw()

	if Input.is_action_just_pressed("interact"):
		var target := get_current_interactable()
		if target != null:
			interaction_requested.emit(target)


func get_current_interactable() -> Area2D:
	var best: Area2D
	var best_distance := INF
	for area: Area2D in interaction_area.get_overlapping_areas():
		if not area.has_method("get_prompt_text") or is_ancestor_of(area):
			continue
		var needed: Vector2 = area.get("face_direction")
		if needed != Vector2.ZERO and needed != facing:
			continue
		var distance := interaction_area.global_position.distance_squared_to(area.global_position)
		if distance < best_distance:
			best = area
			best_distance = distance
	return best


func wake_up() -> void:
	set_physics_process(false)
	for index in range(WAKE_FRAMES.size()):
		_wake_frame = index
		queue_redraw()
		await get_tree().create_timer(0.52 if index == 0 else 0.24).timeout
	_wake_frame = -1
	queue_redraw()
	set_physics_process(true)


func _draw() -> void:
	if _wake_frame >= 0:
		_draw_pose(WAKE_SHEET, WAKE_FRAMES[_wake_frame], sprite_height / 458.0)
		return
	var walk_scale := sprite_height / 261.0
	var direction := maxi([Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT, Vector2.UP].find(facing), 0)
	if pose_sheet != null:
		var step := mini(int(_walk_time / 0.12), 3)
		var ratio := sprite_height / POSE_HEIGHT
		var left := -roundf(POSE_CELL.x * ratio / 2.0)
		var top := roundf(FEET_Y - POSE_FOOT * ratio)
		var neck := top + roundf(POSE_NECK * ratio)
		var width := roundf(POSE_CELL.x * ratio)
		var head_src := Rect2(Vector2(0, direction * POSE_CELL.y), Vector2(POSE_CELL.x, POSE_NECK))
		var body_src := Rect2(Vector2(step * POSE_CELL.x, direction * POSE_CELL.y + POSE_NECK), Vector2(POSE_CELL.x, POSE_CELL.y - POSE_NECK))
		draw_texture_rect_region(pose_sheet, Rect2(left, top, width, neck - top), head_src)
		draw_texture_rect_region(pose_sheet, Rect2(left, neck, width, roundf(FEET_Y + (POSE_CELL.y - POSE_FOOT) * ratio) - neck), body_src)
		return
	var step_index := mini(int(_walk_time / 0.12), 3)
	if direction == 3:
		_draw_carry_item(direction, step_index)
		_draw_pose(WALK_SHEET, WALK_FRAMES[direction][step_index], walk_scale)
		return
	_draw_walk(direction, step_index, walk_scale)
	_draw_carry_item(direction, step_index)


func _draw_carry_item(direction: int, step_index: int) -> void:
	if carry_item.is_empty():
		return
	var bob := float(step_index % 2)
	var k := sprite_height / 38.0
	if carry_item == "mala":
		var x: float = [3.0, -9.0, -3.0, -12.0][direction]
		draw_texture_rect(LUGGAGE_ICON, Rect2(Vector2(x, -9.0 + bob) * k, Vector2(12, 10) * k), false)
	elif carry_item == "cafe" and direction != 3:
		var at := Vector2([3.0, -8.0, 5.0, 0.0][direction], -14.0 + bob) * k
		var handle_x := at.x - 1.0 if direction == 1 else at.x + 3.0
		draw_rect(Rect2(at, Vector2(3, 3)), Color("f3ead6"))
		draw_rect(Rect2(at, Vector2(3, 1)), Color("5a3320"))
		draw_rect(Rect2(handle_x, at.y + 1.0, 1, 1), Color("f3ead6"))


func _draw_walk(direction: int, step_index: int, walk_scale: float) -> void:
	var frame: Rect2 = WALK_FRAMES[direction][step_index]

	# Keep the same face and glasses in every step for this direction.
	var standing: Rect2 = WALK_FRAMES[direction][0]
	var head := Rect2(standing.position, Vector2(standing.size.x, HEAD_HEIGHT))
	var body := Rect2(frame.position + Vector2(0, HEAD_HEIGHT), frame.size - Vector2(0, HEAD_HEIGHT))
	var head_width := roundf(head.size.x * walk_scale)
	var body_width := roundf(body.size.x * walk_scale)
	var top := FEET_Y - sprite_height
	var seam := top + roundf(HEAD_HEIGHT * walk_scale)
	draw_texture_rect_region(WALK_SHEET, Rect2(-floorf(head_width / 2.0), top, head_width, seam - top), head)
	draw_texture_rect_region(WALK_SHEET, Rect2(-floorf(body_width / 2.0), seam, body_width, FEET_Y - seam), body)


func _draw_pose(sheet: Texture2D, frame: Rect2, ratio: float) -> void:
	var size := (frame.size * ratio).round()
	var feet := Vector2(0, FEET_Y)
	draw_texture_rect_region(sheet, Rect2(feet - Vector2(roundf(size.x / 2.0), size.y), size), frame)
