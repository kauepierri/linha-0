# Protótipo inicial — prólogo e vagão

## Escopo

Este marco prova o fluxo **menu → quadrinhos → vagão → fim do trecho jogável**. Usa as duas imagens oficiais disponíveis em `assets/story/`. A estação 01, Sol, os enigmas e a chegada do trem pertencem à etapa seguinte.

Os sprites e o cenário do vagão ainda são provisórios. Nenhuma arte definitiva foi criada para o jogo.

## Estrutura

```text
scenes/
  main/       tela inicial
  story/      leitor reutilizável de quadrinhos
  game/       vagão e personagem
scripts/
  main/       fluxo do menu
  story/      leitura de sequências JSON
  game/       movimento, interação e cenário
  shared/     configuração central de controles
assets/
  story/      ilustrações aprovadas do modo história
  sprites/    sprites independentes do modo jogável
  tilesets/   tiles para cenários modulares
  ui/         recursos visuais de interface
  audio/      música e efeitos
data/story/   sequência e textos separados da cena de quadrinhos
resources/    recursos reutilizáveis do Godot
tests/        verificação automatizável do protótipo
```

## Controles e validação

- **Novo jogo** inicia a sequência narrativa.
- **Enter, Espaço ou Avançar** troca manualmente o quadrinho.
- No vagão, **WASD ou setas** movimentam Pierre em quatro direções.
- **E** interage com o quadro de horários, a mala e o assento livre.
- Sentar no assento abre a tela de conclusão do trecho.

Resolução lógica: 640 × 360. A janela inicia em 1280 × 720 com escala inteira. A filtragem nearest e o ajuste de transformações/vértices ao pixel mantêm as formas do modo jogável nítidas.

Para abrir, importe a pasta do repositório no Godot e execute `project.godot`. A cena inicial está em `scenes/main/main_menu.tscn`.

Para verificar movimento, colisão com a parede, interação contextual e conclusão do assento, execute no terminal do Godot: `godot --headless --path . --script res://tests/prototype_smoke.gd`.

## Ajustar o vagão no editor

A cena `scenes/game/train_carriage.tscn` guarda o cenário inteiro como nós visíveis no editor:

- `Background`: arte do vagão. `Props`: mala e quadro de horários desenhados por cima.
- `Collisions`: uma caixa por parede, banco (`SeatTop1`…`SeatBottom6`, da esquerda para a direita) e mesa.
- `Interactables`: `FreeSeat` (assento da janela, o mesmo do quadrinho), `Luggage` e `Timetable`. Textos e verbos ficam no Inspector.
- `Room`: agrupa fundo, objetos, colisões e interações. O `Scale` dele ajusta o tamanho do vagão sem mudar o Pierre.
- `Pierre`: posição inicial no Inspector. A altura padrão (38 px) vem de `player.tscn` e vale para todas as cenas.

Para mover algo, selecione o nó e arraste na viewport 2D ou edite `Position` no Inspector. O script `train_carriage.gd` cuida só da interface e do fim do trecho.

Para testar só o vagão, abra a cena e pressione **F6** (Executar cena atual). O mesmo vale para `arrival_platform.tscn`.

## MCP para Godot

Foi encontrada uma extensão comunitária de MCP no catálogo de assets do Godot. Ela oferece controle do editor, mas adiciona uma extensão ao projeto e um servidor local Python. Para este protótipo, o editor oficial, o modo headless e a automação da interface já cobrem execução e inspeção; a extensão não é necessária e não foi instalada.
