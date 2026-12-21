# Estação 01 — Estação de Chegada

## Função

Ensinar a exploração e a interação sem tutorial extenso; apresentar Sol; levar o jogador a restaurar a energia e depois configurar a sinalização para fazer um trem aparecer.

## Planta lógica

~~~text
                         NORTE
        ┌────────────────────┬────────────────────┐
        │ DEPÓSITO DE        │ SALA ELÉTRICA      │
        │ MANUTENÇÃO         │ PUZZLE 01          │
        │ Fusível / planta   │ Quadro de circuitos│
        ├───────────┬────────┴───────────┬────────┤
        │ BILHETERIA│ SAGUÃO / RELÓGIO   │ CABINE │
        │ Horários  │ Encontro com Sol  │ SINAIS │
        │ Bilhetes  │ Quadro de avisos  │ PUZZLE │
        └───────────┴──────────┬─────────┴────────┤
                               │                  │
                    PLATAFORMA A / TRILHOS        │
                    Local de chegada do trem     │
                    e saída para a próxima área  │
~~~

A planta é esquemática. A construção real deve usar blocos/tiles e conexões simples, sem exigir geometria complexa.

## Áreas

### Plataforma A
- Ponto inicial.
- O protagonista desperta após a travessia.
- Trilhos vazios e sinal de entrada apagado.
- A composição que o trouxe não está disponível.
- Depois do segundo puzzle, o trem aparece aqui.

### Saguão
- Área central e segura.
- Relógio parado em 03:17.
- Bancos, quadro de avisos e alto-falante.
- Sol é encontrado aqui, próximo a uma luminária de emergência.
- O quadro de avisos contém a pista visual do circuito.

### Bilheteria
- Tabela de horários.
- Bilhete/ordem de circulação.
- Mapa simplificado da via.
- Balcão e gavetas para examinar.

### Depósito de manutenção
- Acesso simples, sem puzzle próprio.
- Bancada, caixa de ferramentas e fusível de cerâmica sobressalente.
- Diagrama de manutenção com a sequência dos circuitos.

### Sala elétrica
- Quadro geral com encaixe para fusível.
- Três comandos de circuito: saguão, relógio e sinalização.
- Puzzle 01.

### Cabine de sinalização
- Sem energia no início.
- Porta ou grade libera quando o sistema elétrico volta.
- Painel de rota com três controles: entrada, desvio e plataforma.
- Puzzle 02.

## Objetos interativos

| ID sugerido | Objeto | Local | Estado inicial | Resultado |
|---|---|---|---|---|
| clock_hall | Relógio | Saguão | Parado em 03:17 | Registro consultável; passa a funcionar após energia |
| notice_board | Quadro de avisos | Saguão | Papel parcialmente apagado | Pista do Puzzle 01; Sol revela partes apagadas |
| sol_character | Sol | Saguão | Aguardando interação | Companheiro desbloqueado |
| timetable | Tabela de horários | Bilheteria | Legível, incompleta | Indica horário e destino da composição |
| circulation_order | Ordem de circulação | Bilheteria | Dobrado/rasgado | Indica a rota de chegada |
| track_map | Mapa de trilhos | Bilheteria ou cabine | Parcialmente visível | Ajuda a interpretar o painel |
| spare_fuse | Fusível de cerâmica | Depósito | Sobre a bancada | Item-chave do Puzzle 01 |
| maintenance_diagram | Diagrama de manutenção | Depósito | Desbotado | Confirma ordem dos circuitos |
| power_panel | Quadro elétrico | Sala elétrica | Sem fusível e desligado | Puzzle 01 |
| signal_panel | Painel de sinalização | Cabine | Inativo | Puzzle 02 |
| platform_signal | Sinal da plataforma | Plataforma A | Apagado | Acende quando a rota é configurada |
| train_01 | Composição ferroviária | Plataforma A | Ausente | Aparece após Puzzle 02 |

## Colecionáveis opcionais

A primeira estação pode ter três objetos opcionais:
1. Bilhete antigo: registro de uma viagem anterior.
2. Etiqueta de bagagem: nome ou destino parcialmente apagado.
3. Cartão-postal: imagem da estação quando ainda funcionava.

Eles entram no Arquivo do Viajante e adicionam contexto. Nenhum é necessário para terminar os dois puzzles.

## Fluxo sugerido

1. Prólogo breve: o trem atravessa um trecho anômalo; som e luz falham.
2. O protagonista desperta na estação.
3. Aprende a caminhar e examinar um objeto.
4. Encontra Sol no saguão.
5. Explora bilheteria e depósito; encontra documentos e o fusível.
6. Usa Sol para revelar a pista parcialmente apagada.
7. Resolve o Puzzle 01 e restaura a energia.
8. A cabine de sinalização fica acessível.
9. Cruza tabela, ordem de circulação e mapa para resolver o Puzzle 02.
10. O sinal muda, o trem aparece e a próxima estação é desbloqueada.

## Persistência

Ao sair da estação, salvar:
- estado de energia;
- estado do painel de sinalização;
- puzzle 01 resolvido;
- puzzle 02 resolvido;
- Sol desbloqueado;
- itens-chave recolhidos;
- colecionáveis encontrados;
- documentos consultados.

Ao retornar, não exigir que o jogador repita puzzles já resolvidos.
