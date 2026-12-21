# LINHA 0

Jogo independente da **Grimo Jogos**.

Uma aventura 2D de investigação, puzzles, exploração e colecionáveis. O protagonista embarca em um trem, adormece durante a viagem e desperta em uma estação abandonada na Outra Margem. Para encontrar o caminho de volta, precisa investigar uma rede ferroviária esquecida, conhecer seus habitantes e reativar conexões entre estações.

## Direção atual

- **Gênero:** aventura, investigação e puzzles.
- **Câmera:** top-down 3/4.
- **Arte:** pixel art detalhada, com escopo adequado a uma produção independente.
- **Motor pretendido:** Godot 4.
- **Linguagem:** GDScript.
- **Agente de desenvolvimento:** Codex.
- **Pilares:** investigação, enigmas dedutíveis, exploração, itens e colecionáveis, narrativa ambiental.
- **Personagens:** Sol, Lua e Sombra.

## Estado do projeto

O prólogo jogável inclui a sequência de quadrinhos, a exploração do vagão, a travessia animada e o despertar na plataforma. O restante da Estação 01, incluindo o encontro com Sol e os puzzles, pertence à etapa seguinte.

As duas imagens narrativas aprovadas estão em `assets/story/`. A sequência carrega os arquivos pelo caminho indicado em `data/story/prologue.json`.

### Executar o protótipo

Abra esta pasta no Godot 4 e pressione **F5** (ou use **Executar projeto**). A entrada principal é `scenes/main/main_menu.tscn`.

- **Novo jogo:** abre as duas imagens do prólogo; avance com **Enter**, **Espaço** ou o botão na tela.
- **WASD/setas:** movimentar Pierre no vagão.
- **E:** ler o quadro, examinar a mala ou sentar no assento livre. Selecione **Continuar** para ver os três quadros da travessia.
- No último quadro, selecione **Continuar** para chegar à plataforma. Depois que Pierre se levantar, explore com **WASD/setas**, examine o sinal apagado com **E** ou volte ao menu com **Esc**.

Não iniciar a produção de várias estações antes de validar o protótipo.

## Documentação

- [GDD — visão e mecânicas](docs/GDD.md)
- [Lore e conexão com a Grimo](docs/LORE.md)
- [Estação 01 — mapa e objetos](docs/STATION_01.md)
- [Puzzles da Estação 01](docs/PUZZLES_STATION_01.md)
- [Direção de arte](docs/ART_DIRECTION.md)
- [Instruções permanentes para agentes](AGENTS.md)

## Como começar futuramente

1. Instalar uma versão estável do Godot 4 compatível com o projeto.
2. Abrir este repositório como projeto Godot.
3. Ler AGENTS.md e os documentos em docs/.
4. Implementar o protótipo da Estação 01 em pequenas entregas verificáveis.
5. Executar e testar cada alteração antes de avançar.

## Regras de produção

- Preservar a distinção entre lore canônica da Sociedade Grimo e propostas ainda não aprovadas para Linha 0.
- Não inventar a revelação final antes de estruturar a narrativa completa.
- Não adicionar combate, crafting amplo ou sistemas que não sejam necessários ao primeiro protótipo.
- Não substituir artes oficiais dos personagens por versões inconsistentes geradas aleatoriamente.
- Manter o projeto executável ao fim de cada etapa.
