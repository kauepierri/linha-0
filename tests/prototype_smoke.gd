extends SceneTree

## Verificação manual automatizável do movimento, colisão e interação do prólogo.

func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var input_setup := load("res://scripts/shared/input_setup.gd").new() as Node
	root.add_child(input_setup)
	input_setup._ready()
	if not root.has_node("Inventory"):
		var inventory := load("res://scripts/shared/inventory.gd").new() as Node
		inventory.name = "Inventory"
		root.add_child(inventory)
	if not root.has_node("Notebook"):
		var notebook := load("res://scripts/shared/notebook.gd").new() as Node
		notebook.name = "Notebook"
		root.add_child(notebook)
	var game_scene := load("res://scenes/game/train_carriage.tscn") as PackedScene
	var game := game_scene.instantiate() as Node2D
	root.add_child(game)
	await process_frame
	await physics_frame
	var player := game.get_node("Pierre") as CharacterBody2D
	if not _check(player != null, "Pierre precisa estar na cena do vagão."):
		return

	var start_x: float = player.position.x
	Input.action_press("move_right")
	await create_timer(0.6).timeout
	Input.action_release("move_right")
	if not _check(player.position.x > start_x + 35.0, "Pierre precisa se mover para a direita."):
		return

	# Posições lidas da cena: o teste continua valendo se o cenário mudar.
	var wall_left := game.get_node("Walls/Left") as Node2D
	var wall_edge: float = wall_left.global_position.x + ((wall_left.get_node("Shape") as CollisionShape2D).shape as RectangleShape2D).size.x / 2.0
	player.position = Vector2(wall_edge + 15.0, 188.0)
	Input.action_press("move_left")
	await create_timer(0.5).timeout
	Input.action_release("move_left")
	if not _check(player.position.x >= wall_edge and player.position.x < wall_edge + 15.0, "A parede do vagão precisa bloquear Pierre."):
		return

	var seat := game.get_node("Room/Interactables/FreeSeat") as Area2D
	player.position = Vector2(seat.global_position.x, 186.0)
	player.set("facing", Vector2.UP)
	await physics_frame
	await physics_frame
	var target := player.call("get_current_interactable") as Area2D
	if not _check(target == seat, "O assento 3 precisa aparecer como interação próxima."):
		return

	# Sequência do vagão: mala > bilhete > levar a mala > café > sentar.
	var items := game.get_node("Room/Interactables")
	game.call("_on_interaction_requested", seat)
	if not _check(not bool(game.get("_finish_overlay").visible), "Sem mala e café, Pierre não pode sentar."):
		return
	game.call("_on_interaction_requested", items.get_node("Luggage"))
	if not _check(bool(game.get("_ticket").visible), "Abrir a mala precisa mostrar o bilhete."):
		return
	game.call("_close_ticket")
	if not _check(root.get_node("Notebook").call("has_note", "bilhete"), "O bilhete precisa entrar no caderno."):
		return
	game.call("_on_interaction_requested", items.get_node("Luggage"))
	if not _check(root.get_node("Inventory").call("has_item", "mala"), "Ao pegar, a mala vai para o inventário."):
		return
	game.call("_on_interaction_requested", seat)
	game.call("_on_interaction_requested", game.get_node("CafeRoom/Interactables/Coffee"))
	game.call("_on_interaction_requested", seat)
	if not _check(bool(game.get("_finish_overlay").visible), "Com a mala no lugar e o café, Pierre senta e o trecho termina."):
		return

	# A tela final precisa funcionar só com o teclado, por Enter, Espaço ou E.
	for key: Key in [KEY_ENTER, KEY_SPACE, KEY_E]:
		await _press_key(key)
		if not _check(current_scene != null and current_scene.scene_file_path == "res://scenes/story/crossing.tscn", "A tecla %s precisa continuar para a travessia." % OS.get_keycode_string(key)):
			return
		unload_current_scene()
		await process_frame

	# Voltar ao menu encerra a partida: a próxima começa sem itens nem anotações.
	var menu := load("res://scenes/main/main_menu.tscn").instantiate() as Control
	root.add_child(menu)
	await process_frame
	if not _check((root.get_node("Inventory").get("items") as Array).is_empty(), "Uma partida nova precisa começar sem itens."):
		return
	if not _check((root.get_node("Notebook").get("notes") as Array).is_empty(), "Uma partida nova precisa começar sem anotações."):
		return
	print("PASS: movimento, colisão, mala, bilhete, caderno, café, conclusão pelo teclado e partida nova limpa.")
	quit(0)


func _press_key(key: Key) -> void:
	for pressed: bool in [true, false]:
		var event := InputEventKey.new()
		event.keycode = key
		event.physical_keycode = key
		event.pressed = pressed
		Input.parse_input_event(event)
		await process_frame
		await process_frame


func _check(condition: bool, message: String) -> bool:
	if not condition:
		printerr("FAIL: " + message)
		quit(1)
		return false
	return true
