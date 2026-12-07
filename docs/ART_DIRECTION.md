# Direção de arte — Linha 0

## Direção escolhida para o protótipo

- 2D top-down 3/4.
- Pixel art detalhada.
- Escopo de arte independente: composição rica, mas construída com poucos tilesets reutilizáveis.
- Ambientes acolhedores e misteriosos, com melancolia leve.
- Nada de terror gore, excesso de partículas ou efeitos que prejudiquem a leitura dos puzzles.

## Referência de linguagem

Usar como referências de estudo:
- Forager: leitura clara do mapa e progressão em áreas pequenas.
- Stardew Valley: personagens expressivos e cenário legível.
- Eastward: riqueza de cenário e paleta pixel art; não copiar sua complexidade de produção.
- Animal Well: segredo ambiental e uso inteligente de itens.
- Tunic: registros, mapas e descobertas que o jogador interpreta.

As referências servem para orientar a qualidade e a sensação, não para copiar arte, personagens, layouts, interface ou conteúdo.

## Câmera e grade

A câmera deve mostrar o personagem e uma área suficiente para explorar sem perder detalhes interativos. O protótipo deve testar:
- resolução interna 640x360 como ponto de partida, ajustável;
- tile size de 16x16 ou 32x32, a validar com o tamanho do protagonista e a densidade do cenário;
- escala inteira para preservar pixels nítidos;
- movimento e colisões alinhados à grade, sem restringir a movimentação a passos de tile.

Não fixar definitivamente esses valores antes de testar a primeira cena.

## Paleta inicial

- Roxos e azuis escuros para sombras e áreas abandonadas.
- Âmbar, dourado suave e amarelo para luzes e energia.
- Cinzas azulados para metal, trilhos e equipamentos.
- Verdes discretos para vegetação que invade as estruturas.

O contraste deve ajudar o jogador a identificar objetos interativos sem transformar tudo em brilho.

## Personagens

Sol, Lua e Sombra devem manter as silhuetas e características das artes de referência fornecidas pelo usuário. Criar uma folha de modelo aprovada antes de produzir animações finais.

Cada personagem precisa de:
- animação idle;
- caminhada em quatro direções;
- reação curta ao encontrar uma pista;
- animação de habilidade simples.

Manter proporções, olhos, paleta e silhueta consistentes em todas as imagens.

## Cenários e tilesets

Separar em recursos independentes:
- chão;
- parede e arquitetura;
- trilhos;
- plataformas;
- mobiliário;
- máquinas;
- sinalização;
- vegetação;
- elementos interativos;
- luzes e efeitos;
- itens colecionáveis.

Não usar uma imagem única da estação como cenário final, pois o protagonista precisa caminhar atrás e à frente de objetos e interagir com partes independentes.

## Produção com IA

A IA pode criar estudos visuais, variações de cenário, conceitos de personagens e objetos. Antes da integração:
- conferir transparência;
- conferir dimensões e alinhamento da spritesheet;
- revisar consistência entre quadros;
- retirar pixels soltos e artefatos;
- confirmar que os objetos importantes são legíveis no tamanho real;
- registrar origem e licença de recursos externos.

Usar imagens geradas como conceito até serem preparadas como sprites e tilesets utilizáveis.
