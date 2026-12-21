# Guia Visual — Linha 0 | v1.1

Aprovado em 07/12/2026. Referências oficiais: imagem da estação ferroviária em pixel art; arte original de Sol, Lua e Sombra; fichas aprovadas de Pierre e Miss Simons (sem bolsa e cachecol). As imagens ainda precisam ser anexadas ao repositório.

## Distinção visual obrigatória — v1.1 (07/12/2026)

**[HISTÓRIA]** A imagem aprovada de Pierre sentado na cama arrumando a mochila, quadro somente de montanhas e luz quente da janela, é a nova referência principal para todas as ilustrações narrativas. Pixel art de acabamento intermediário: pixels visíveis porém finos, sombreamento controlado, contornos limpos, proporções estilizadas da ficha turnaround, sem realismo excessivo nem pixelização grosseira. Preservar cabelo, barba, óculos, roupas e mochila. Enquadramento cinematográfico 16:9, sem textos ou balões embutidos. Usar a própria imagem como referência nas próximas gerações; variar iluminação conforme a cena. A arte anterior do trem permanece referência de composição e decoração, mas seu acabamento deve seguir esta nova âncora quando necessário.

**[JOGO]** Pixel art de resolução efetiva inferior, pixels mais evidentes, sprite scale oficial (personagens menores e simplificados), câmera superior 3/4 e cenário modular sem personagens incorporados. A diferença entre história e jogo deve ser evidente. Os parâmetros de resolução continuam sujeitos a teste no Godot.

**Imagem oficial:** As duas imagens oficiais do prólogo, Cena 01, foram aprovadas em 07/12/2026: Imagem 01 — Pierre em casa; Imagem 02 — chegada à Estação Central. Ambas widescreen 16:9, com a mesma direção de arte narrativa (pixel art intermediária, contornos definidos, sombreamento controlado e luz cinematográfica), baseada no acabamento da Estação Central. Arquivos oficiais na biblioteca: Linha 0 - Prologo - Cena 01 - Imagem 01 - 16x9.png e Linha 0 - Prologo - Cena 01 - Imagem 02 - 16x9.png. Substituem as versões anteriores como referências oficiais. Upload binário ao GitHub pendente.

## Estilo e câmera
- Pixel art detalhada, acabamento artesanal, perspectiva superior 3/4.
- Atmosfera acolhedora, misteriosa e levemente surreal.
- Câmera afastada na exploração e aproximações em momentos narrativos importantes.
- Personagens estilizados, pequenos e expressivos; objetos interativos legíveis.
- Cada estação possui arquitetura, vegetação, clima, iluminação e paleta próprios, preservando a mesma linguagem visual.
- Iluminação atmosférica; evitar excesso de partículas, fotorrealismo, 3D, estética vetorial e suavização excessiva.

## Paleta de referência
Cores estruturais propostas e aprovadas como referência (não extraídas exatamente das imagens): sombra #211D35, azul #45466C, violeta #79618F, madeira #88694F, marfim #E5D3B7.
- Sol: #B96125, #F1AB32, #FFE49A.
- Lua: #53558D, #9297D4, #DBE8FF.
- Sombra: #181321, #342346, #FFE35C.
Não impor a paleta noturna a todas as estações.

## Parâmetros técnicos a validar no Godot
- Resolução interna: 640 × 360 px (16:9).
- Tiles: 32 × 32 px.
- Pierre e Miss Simons: sprites de até 48 × 48 px.
- Sol, Lua e Sombra: sprites de até 32 × 32 px.
- Movimento em quatro direções, sem exigir passos discretos de tile.
- Escala inteira quando possível, filtragem nearest e pixels nítidos.
Validar legibilidade, proporções e densidade antes de produzir spritesheets definitivas.

## Personagens
Preservar silhueta, proporções, paleta, olhos, roupas e características das referências aprovadas. Pierre: cabelo castanho escuro ondulado, barba, óculos arredondados, jaqueta verde-musgo, camiseta e calça escuras, botas e mochila marrom. Miss Simons: cabelo castanho longo, óculos, jaqueta larga bege, suéter creme, calça larga marrom e tênis brancos; sem bolsa e cachecol. Sol, Lua e Sombra seguem as artes originais. Preparar idle, caminhada em quatro direções e reações; animações de habilidade conforme necessidade. Fichas conceituais não são spritesheets prontas.

## Cenários e produção
Separar chão, paredes, arquitetura, trilhos, plataformas, móveis, máquinas, sinalização, vegetação, objetos interativos, efeitos e colecionáveis. Não usar uma imagem única como cenário jogável final. Usar referências aprovadas e uma imagem-âncora por ambiente; revisar transparência, dimensões, alinhamento, pixels soltos, consistência de quadros, legibilidade e licença de recursos externos. Referências de estudo anteriores: Forager, Stardew Valley, Eastward, Animal Well e Tunic; não copiar seus recursos.

## Prompt-base
Preserve rigorosamente a identidade visual de Linha 0, um jogo 2D de aventura, investigação e mistério.

Utilize pixel art detalhada, perspectiva superior 3/4, proporções estilizadas, texturas artesanais e iluminação atmosférica.

Respeite as imagens de referência fornecidas, mantendo a aparência dos personagens, a escala dos objetos, a densidade dos pixels e o nível de acabamento.

A atmosfera deve ser acolhedora, misteriosa e levemente surreal.

Evite fotorrealismo, renderização 3D, estética vetorial, suavização excessiva e alterações nos personagens aprovados.

## Próximo estudo
Cena 02 — trecho jogável do embarque, com sprites independentes e cenário de menor resolução.
