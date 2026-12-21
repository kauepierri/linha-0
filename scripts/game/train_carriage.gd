extends Node2D

## O cenário, as colisões, os objetos e o Pierre ficam na cena (train_carriage.tscn).
## Este script cuida do texto na tela e da sequência do vagão:
## achar a mala > ler o bilhete > levar a mala ao assento 3 > pegar café > sentar.

const CROSSING_SCENE := "res://scenes/story/crossing.tscn"
const LUGGAGE_ICON := preload("res://assets/game/mala.png")
const COFFEE_ICON := preload("res://assets/game/cafe_icone.png")
const TICKET_TEXT := "[center][b]BILHETE DE PASSAGEM[/b]\n\nPartida  18:40\nVagão  2     Assento  3  (janela)[/center]"
const TIMETABLE_TEXT := "[center][b]PRÓXIMAS PARADAS[/b][/center]\n18:40   Partida\n19:55   Vale Alto\n21:10   Ponte Seca\n[color=#a3261e][s]03:17   ................[/s]  riscado à mão[/color]\n06:30   Terminal"

@onready var _player: CharacterBody2D = $Pierre
@onready var _luggage: Area2D = $Room/Interactables/Luggage
@onready var _free_seat: Area2D = $Room/Interactables/FreeSeat
@onready var _luggage_spot: Marker2D = $Room/Interactables/FreeSeat/LuggageSpot
@onready var _hud: Node2D = $InteractionHud

# Progresso do vagão. Cada etapa é um sim/não, então dá para pegar a mala de volta a qualquer momento.
var ticket_read := false
var carrying := false
var luggage_placed := false
var has_coffee := false
var _objective: Label
var _finish_overlay: ColorRect
var _continue_button: Button
var _ticket: Control
var _card_text: RichTextLabel
var _card_hint: Label


func _ready() -> void:
	_build_hud()
	_hud.call("setup", _player)
	_player.interaction_requested.connect(_on_interaction_requested)
	_say("Onde foi parar a minha mala?", 4.0)


func _process(_delta: float) -> void:
	_objective.text = "●  " + _goal_text()


func _unhandled_input(event: InputEvent) -> void:
	if _ticket.visible and (event.is_action_pressed("interact") or event.is_action_pressed("advance")):
		get_viewport().set_input_as_handled()
		_close_ticket()
	elif _finish_overlay.visible and event.is_action_pressed("interact"):
		# Enter e Espaço já acionam o botão selecionado; aqui o E faz o mesmo.
		get_viewport().set_input_as_handled()
		_start_crossing()


func _goal_text() -> String:
	if not ticket_read:
		return "Procure sua mala."
	if not luggage_placed:
		return "Leve a mala até o assento 3."
	if not has_coffee:
		return "Pegue um café no vagão ao lado."
	return "Volte ao assento 3 e sente."


func _say(text: String, seconds := 3.5) -> void:
	_hud.call("say", text, seconds)


func _build_hud() -> void:
	var ui := CanvasLayer.new()
	add_child(ui)
	_objective = Label.new()
	_objective.position = Vector2(8, 6)
	_objective.size = Vector2(400, 16)
	_objective.add_theme_font_size_override("font_size", 10)
	_objective.add_theme_color_override("font_color", Color("fff4d8"))
	_objective.add_theme_color_override("font_outline_color", Color("1c1014"))
	_objective.add_theme_constant_override("outline_size", 4)
	ui.add_child(_objective)

	_finish_overlay = ColorRect.new()
	_finish_overlay.color = Color(0.08, 0.07, 0.12, 0.88)
	_finish_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_finish_overlay.visible = false
	ui.add_child(_finish_overlay)
	var panel := Panel.new()
	panel.position = Vector2(130, 95)
	panel.size = Vector2(380, 170)
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("29243d")
	panel_style.border_color = Color("a9805b")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(4)
	panel.add_theme_stylebox_override("panel", panel_style)
	_finish_overlay.add_child(panel)
	var heading := Label.new()
	heading.text = "ASSENTO 3"
	heading.position = Vector2(22, 22)
	heading.size = Vector2(336, 32)
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_color_override("font_color", Color("f1ab72"))
	heading.add_theme_font_size_override("font_size", 19)
	panel.add_child(heading)
	var detail := Label.new()
	detail.text = "Pierre se acomoda junto à janela, com o café."
	detail.position = Vector2(20, 64)
	detail.size = Vector2(340, 26)
	detail.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	detail.add_theme_color_override("font_color", Color("e5d3b7"))
	detail.add_theme_font_size_override("font_size", 13)
	panel.add_child(detail)
	_build_ticket(ui)
	var menu_button := Button.new()
	menu_button.text = "CONTINUAR"
	menu_button.position = Vector2(106, 111)
	menu_button.size = Vector2(168, 34)
	menu_button.pressed.connect(_start_crossing)
	panel.add_child(menu_button)
	_continue_button = menu_button


func _on_interaction_requested(target: Area2D) -> void:
	if _ticket.visible:
		return
	match target.name:
		"WrongSeat":
			_say("Esse é o 10. O meu é o 3." if ticket_read else "Esse não parece ser o meu lugar. O bilhete está na mala.")
		"Luggage":
			if not ticket_read:
				_open_ticket()
			elif not carrying:
				_pick_up_luggage()
		"FreeSeat":
			if carrying:
				_place_luggage()
			elif not ticket_read:
				_say("Ainda não sei qual é o meu lugar.")
			elif not luggage_placed:
				_say("É aqui. Mas falta a minha mala.")
			elif not has_coffee:
				_say("Antes de sentar, um café.")
			else:
				_sit_down()
		"Coffee":
			if has_coffee:
				_say("Uma xícara já basta.")
			elif not luggage_placed:
				_say("Primeiro quero deixar a mala no meu lugar.")
			else:
				has_coffee = true
				Inventory.add_item("cafe", "Café", COFFEE_ICON)
				_say("Hm, café quente. Agora sim.")
		"Timetable":
			_open_card(TIMETABLE_TEXT, "E  ·  fechar")
		_:
			_say(str(target.call("interact")))


func _open_ticket() -> void:
	_open_card(TICKET_TEXT, "E  ·  guardar o bilhete")


## Cartão em tela cheia (bilhete, quadro de horários). Fecha com E.
func _open_card(bbcode: String, hint: String) -> void:
	_card_text.text = bbcode
	_card_hint.text = hint
	_ticket.visible = true
	_player.set_physics_process(false)


func _close_ticket() -> void:
	_ticket.visible = false
	# Religa o Pierre um instante depois, senão o mesmo "E" que fechou o cartão abre de novo.
	get_tree().create_timer(0.15).timeout.connect(_player.set_physics_process.bind(true))
	if _card_text.text == TIMETABLE_TEXT:
		Notebook.add_note("horario_0317", "Quadro de horários do trem",
			"Uma das paradas foi riscada à mão. Só dá para ler o horário: 03:17.")
		return
	if not ticket_read:
		ticket_read = true
		Notebook.add_note("bilhete", "Bilhete de Pierre", "Partida 18:40. Vagão 2, assento 3, janela.")
		_luggage.set("verb", "Pegar")
		_say("Estranho... alguém colocou a minha mala em outro lugar.", 4.0)


func _pick_up_luggage() -> void:
	carrying = true
	Inventory.add_item("mala", "Mala", LUGGAGE_ICON)
	if _luggage.has_node("Body"):
		_luggage.get_node("Body").queue_free()
	# A mala sai do chão e só volta a aparecer, como enfeite, ao lado do assento 3.
	_luggage.visible = false
	_luggage.get_node("Shape").set_deferred("disabled", true)
	_luggage.reparent(_luggage_spot)
	_luggage.position = Vector2.ZERO
	_free_seat.set("verb", "Guardar a mala")
	_say("Peguei a minha mala.")


func _place_luggage() -> void:
	carrying = false
	luggage_placed = true
	Inventory.remove_item("mala")
	# A mala vai para o bagageiro, no alto, perto do banco 2.
	_luggage.visible = true
	_luggage.get_node("Sprite").scale *= 0.7
	_free_seat.set("verb", "Sentar")
	if not has_coffee:
		_say("Mala no bagageiro. Acho que vou pegar um café antes de sentar.", 4.0)


func _sit_down() -> void:
	_finish_overlay.visible = true
	_continue_button.grab_focus()
	_player.set_physics_process(false)


func _build_ticket(ui: CanvasLayer) -> void:
	_ticket = ColorRect.new()
	(_ticket as ColorRect).color = Color(0.05, 0.04, 0.08, 0.75)
	_ticket.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_ticket.visible = false
	ui.add_child(_ticket)
	var card := Panel.new()
	card.position = Vector2(170, 95)
	card.size = Vector2(300, 160)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("f1e4c8")
	style.border_color = Color("8a2f2f")
	style.set_border_width_all(3)
	style.set_corner_radius_all(3)
	card.add_theme_stylebox_override("panel", style)
	_ticket.add_child(card)
	_card_text = RichTextLabel.new()
	_card_text.bbcode_enabled = true
	_card_text.scroll_active = false
	_card_text.position = Vector2(16, 12)
	_card_text.size = Vector2(268, 112)
	_card_text.add_theme_font_size_override("normal_font_size", 13)
	_card_text.add_theme_font_size_override("bold_font_size", 13)
	_card_text.add_theme_color_override("default_color", Color("3a1f1a"))
	card.add_child(_card_text)
	var hint := Label.new()
	_card_hint = hint
	hint.position = Vector2(16, 132)
	hint.size = Vector2(268, 18)
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.add_theme_font_size_override("font_size", 10)
	hint.add_theme_color_override("font_color", Color("7a5a44"))
	card.add_child(hint)


func _start_crossing() -> void:
	get_tree().change_scene_to_file(CROSSING_SCENE)
