# Puzzles — Estação 01

Os dois puzzles formam uma sequência: primeiro a estação volta a ter energia; depois a sinalização é configurada e a composição aparece.

As soluções abaixo são a especificação inicial para teste. Ajustar dificuldade após observar pessoas jogando sem ajuda do autor.

---

# Puzzle 01 — Restabelecer a energia

## Objetivo percebido pelo jogador

A estação está às escuras. O quadro elétrico não funciona porque falta um fusível e a sequência dos circuitos foi interrompida.

## Pré-requisitos
- Encontrar Sol no saguão.
- Obter o fusível de cerâmica no depósito de manutenção.
- Examinar o quadro de avisos ou o diagrama de manutenção.

## Pistas

**Pista A — quadro de avisos no saguão:** uma instrução de manutenção está desbotada. O texto visível sugere que o retorno deve começar pelo saguão, passar pelo relógio e terminar na sinalização.

**Pista B — habilidade de Sol:** ao ativar Sol perto do aviso, traços luminosos revelam três ícones quase apagados: luminária, relógio e sinal ferroviário. As mesmas marcas aparecem nos três circuitos do quadro elétrico.

**Pista C — diagrama do depósito:** confirma que o circuito deve ser religado da área comum para os equipamentos de referência e só então para a sinalização.

## Ação

1. Inserir o fusível de cerâmica no encaixe principal.
2. No quadro, ativar os três circuitos nesta ordem:
   - Saguão.
   - Relógio.
   - Sinalização.
3. Se a ordem estiver errada, o quadro emite um estalo e retorna ao estado anterior. Não há dano, perda de item ou penalidade.

## Solução

Fusível instalado + circuitos ativados na sequência Saguão → Relógio → Sinalização.

## Feedback e recompensa

- O zumbido elétrico retorna.
- As luminárias acendem em sequência.
- O relógio volta a funcionar, mas permanece indicando 03:17 por alguns instantes.
- A porta/grade da cabine de sinalização destrava.
- A cabine e o painel do Puzzle 02 ficam acessíveis.
- O Arquivo do Viajante registra “Energia restabelecida”.

## Dica progressiva

1. “O quadro não pede apenas que você ligue tudo. Ele pede uma ordem.”
2. “Observe os três símbolos no aviso e procure os mesmos símbolos no quadro.”
3. “Comece pelo saguão, depois o relógio e, por último, a sinalização.”

---

# Puzzle 02 — Chamar a composição

## Objetivo percebido pelo jogador

A energia voltou, mas a plataforma continua vazia. O jogador precisa configurar a rota correta no painel de sinalização para que uma composição chegue.

## Pré-requisitos
- Puzzle 01 resolvido.
- Acesso à cabine de sinalização.
- Examinar a tabela de horários, a ordem de circulação e o mapa dos trilhos.

## Pistas

**Pista A — tabela de horários na bilheteria:** registra uma circulação da Linha 0 às 03:17, com chegada prevista à Plataforma A.

**Pista B — ordem de circulação:** indica o percurso da composição: entrada pela via externa, passagem pelo desvio norte e chegada à Plataforma A.

**Pista C — mapa de trilhos:** mostra o desenho físico da via e a correspondência entre cada trecho e os três controles do painel: Entrada, Desvio e Plataforma.

O jogador precisa cruzar as informações: a tabela indica qual circulação procurar; a ordem descreve o caminho; o mapa ensina como traduzir esse caminho para o painel.

## Ação

1. No painel, selecionar a circulação Linha 0.
2. Configurar Entrada para Via Externa.
3. Configurar Desvio para Norte.
4. Configurar Plataforma para A.
5. Acionar o sinal de chamada.

## Solução

Linha 0 + Via Externa + Desvio Norte + Plataforma A; depois acionar a chamada.

## Feedback e recompensa

- Os três indicadores do painel passam de apagados para âmbar.
- O sinal externo acende.
- Uma campainha toca e o som de trilhos se aproxima.
- Uma composição chega à Plataforma A.
- O jogador pode embarcar e desbloquear a próxima estação.
- O Arquivo do Viajante registra “Rota restabelecida”.

## Dica progressiva

1. “A tabela informa qual trem deve chegar, mas não mostra o caminho.”
2. “Compare a ordem de circulação com o desenho dos trilhos.”
3. “A rota é: via externa → desvio norte → Plataforma A.”

---

# Critérios de teste

- O jogador entende que precisa restaurar a energia antes de usar a cabine?
- As pistas estão próximas o suficiente para a primeira estação, mas não tão óbvias que o puzzle pareça apenas apertar botões?
- Sol é percebido como útil, sem tornar-se uma chave universal?
- A solução de cada puzzle pode ser deduzida com os documentos disponíveis?
- O feedback deixa claro quando a ação funcionou?
- O jogador sabe qual nova área foi liberada?
- O trem chegar é uma recompensa visual e sonora marcante?

Se a maioria dos testadores ficar presa sem saber o que examinar, melhorar a sinalização visual ou as dicas; não simplificar automaticamente a lógica.
