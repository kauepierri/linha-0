# GDD — Linha 0

## Visão

Linha 0 é uma aventura 2D de investigação, puzzles, exploração e colecionáveis publicada pela Grimo Jogos. O jogador embarca em um trem, adormece e desperta em uma estação abandonada de uma realidade que não reconhece. Precisa compreender o que ocorreu e reconstruir o caminho de volta.

## Experiência desejada

O jogador deve sentir:
- curiosidade para examinar cada ambiente;
- satisfação ao relacionar pistas distantes;
- vontade de retornar a locais já visitados;
- descoberta gradual de um mundo maior;
- vínculo com Sol, Lua e Sombra;
- tranquilidade para explorar sem pressão de tempo.

Evitar:
- grind;
- combate obrigatório;
- sustos como principal mecanismo;
- puzzles obscuros ou arbitrários;
- longos diálogos explicativos;
- deslocamento repetitivo sem novas descobertas.

## Pilares

1. Puzzles e investigação são o centro do jogo.
2. Exploração e coleta servem à descoberta.
3. Pistas se conectam entre ambientes e estações.
4. Personagens revelam diferentes camadas de um mesmo lugar.
5. Colecionáveis opcionais aprofundam o mundo, sem bloquear a história principal.
6. As soluções precisam ser dedutíveis.
7. A narrativa é principalmente ambiental.

## Câmera e apresentação

- 2D top-down 3/4.
- Pixel art detalhada.
- Movimentação em quatro direções.
- Câmera acompanha o protagonista, com limites definidos por cada estação.
- Cenários construídos com tiles reutilizáveis e objetos separados.
- Referências de sensação e design: exploração de Forager, habitantes simpáticos no espírito de Junimos, segredos ambientais de Animal Well, manual/pistas de Tunic e interpretação de Chants of Sennaar. Não copiar personagens, mapas, interfaces ou conteúdo.

A resolução interna, tile size e dimensão dos sprites devem ser testadas antes da produção definitiva.

## Ciclo principal

Chegar à estação → explorar → examinar → encontrar pistas e itens → ativar habilidade de personagem → deduzir solução → interagir com mecanismo → desbloquear área/conexão → registrar descoberta → viajar → revisitar quando novas habilidades estiverem disponíveis.

## Personagens

| Personagem | Estação de encontro | Percepção principal | Exemplos |
|---|---|---|---|
| Sol | 01 | Energia, luz e vestígios físicos | circuitos, rastros, mecanismos |
| Lua | 02 | Memórias e acontecimentos anteriores | inscrições, cenas residuais, estados passados |
| Sombra | 03 | Ocultação e espaços encobertos | passagens, objetos ocultos, estruturas veladas |

Somente personagens já encontrados podem ser selecionados. A troca altera a percepção/apresentação do ambiente e libera interações específicas. Os três acompanham o protagonista depois do encontro.

## Estações

A progressão será organizada em estações conectadas pela ferrovia. Cada estação deve possuir:
- identidade visual própria;
- espaços exploráveis;
- pelo menos um mistério central;
- puzzles principais e secundários;
- objetos-chave;
- colecionáveis opcionais;
- pistas que se relacionam com outras estações;
- uma conexão ferroviária desbloqueável.

A quantidade final de estações ainda não está aprovada. O protótipo usa apenas a Estação 01.

## Inventário e arquivo

Separar:
- itens-chave: abrem mecanismos ou permitem avançar;
- evidências/registros: documentos, bilhetes, fotografias, mapas e anotações;
- colecionáveis opcionais: objetos de curiosidade e fragmentos narrativos.

O Arquivo do Viajante registra descobertas automaticamente. Não deve entregar a solução; serve para rever pistas e relações já encontradas.

## Progressão e salvamento

O jogo deve preservar:
- estações desbloqueadas;
- puzzles resolvidos;
- itens-chave;
- colecionáveis;
- personagens encontrados;
- pistas/registros consultados.

Ao revisitar uma estação, mecanismos já resolvidos permanecem resolvidos. O mapa ferroviário permite selecionar destinos conhecidos, quando esse sistema for implementado.

## Áudio e feedback

Usar som e ambiente como pistas complementares: ruídos elétricos, relógios, sinalizações, anúncios, campainhas e silêncio. Nenhuma informação essencial deve depender exclusivamente de áudio sem alternativa visual ou opção de acessibilidade.

## Escopo inicial

O protótipo contém:
- prólogo curto;
- Estação 01;
- protagonista;
- Sol;
- inventário mínimo;
- Arquivo do Viajante básico;
- puzzle de energia;
- puzzle de sinalização;
- trem chegando à plataforma.

Fora do escopo do primeiro protótipo: Lua, Sombra, outras estações completas, combate, crafting amplo, economia, multiplayer e geração procedural.
