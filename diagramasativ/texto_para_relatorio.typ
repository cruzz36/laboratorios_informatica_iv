// Este ficheiro foi preparado para ser inserido no relatorio
// como complemento adicional aos diagramas de sequencia e componentes.
// Os caminhos das figuras assumem que os diagramas serao exportados
// posteriormente para PNG e colocados em "relatorio/images/".

Com o intuito de reforcar a modelacao dinamica do sistema, procedemos tambem a elaboracao de um conjunto de diagramas de atividade assistidos por LLM. Enquanto os diagramas de sequencia anteriormente produzidos evidenciam a colaboracao entre objetos e componentes, os diagramas de atividade agora apresentados colocam maior enfase na progressao do workflow, nos pontos de decisao e nas validacoes de regras de negocio associadas a cada caso de uso.

Os diagramas selecionados mantem coerencia com a arquitetura de 3 camadas ja definida e com os subsistemas estabilizados ao longo do trabalho. Os primeiros onze diagramas correspondem aos cenarios dinamicos ja modelados em `diagramasseq/`, agora reinterpretados sob uma perspetiva de fluxo de atividades. Para tornar a documentacao mais completa, foram ainda acrescentados quatro diagramas adicionais para casos em que esta notacao se revela especialmente expressiva: inativacao de utilizadores, edicao de eventos, cancelamento de eventos e ajuste da capacidade de viaturas.

=== Diagrama de atividade para Autenticar no Sistema

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Autenticar no Sistema".
Deves seguir as restricoes seguintes:
- O fluxo deve refletir a arquitetura de 3 camadas ja definida para "O Caderno do Quim".
- O diagrama deve destacar as acoes do utilizador e as validacoes feitas pelo sistema.
- O backend deve recorrer a SSGestaoFacade e UtilizadorDAO.
- Inclui um ramo alternativo para credenciais invalidas ou conta inativa.
```

O output correspondente encontra-se em `diagramasativ/01_autenticar_no_sistema.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_01_autenticar_no_sistema.png"),
  caption: [Diagrama de atividade para autenticar no sistema]
)
```

O diagrama destaca o encadeamento de acoes e decisoes associado ao login, incluindo a validacao da existencia, do estado e das credenciais do utilizador.

=== Diagrama de atividade para Registar Novo Jogador

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Registar Novo Jogador".
Deves seguir as restricoes seguintes:
- O ator principal e o Presidente.
- O fluxo deve passar por Vue.js, API Flask, SSGestaoFacade, UtilizadorDAO e PostgreSQL.
- Deves considerar a criacao de uma entidade Jogador com dados base e contacto de emergencia.
- Inclui ramos alternativos para dados obrigatorios em falta e duplicacao de registo.
```

O output correspondente encontra-se em `diagramasativ/02_registar_novo_jogador.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_02_registar_novo_jogador.png"),
  caption: [Diagrama de atividade para registar novo jogador]
)
```

O diagrama torna explicitas as validacoes de integridade e o circuito de correcao de dados antes da criacao definitiva do novo jogador.

=== Diagrama de atividade para Criar Evento

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Criar Evento".
Deves seguir as restricoes seguintes:
- O ator principal pode ser Treinador ou Presidente; usa Treinador no cenario principal.
- O fluxo deve passar por Vue.js, API Flask, SSEventosFacade, EventoDAO e PostgreSQL.
- O diagrama deve mostrar a validacao de conflitos de horario/local.
- Deves representar a criacao de um Evento do tipo Treino ou Jogo.
```

O output correspondente encontra-se em `diagramasativ/03_criar_evento.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_03_criar_evento.png"),
  caption: [Diagrama de atividade para criar evento]
)
```

Este diagrama evidencia a sequencia de decisoes que antecedem o agendamento, com particular enfoque na verificacao de conflitos de agenda.

=== Diagrama de atividade para Publicar Comunicado

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Publicar Comunicado".
Deves seguir as restricoes seguintes:
- O ator principal e o Presidente.
- O fluxo deve passar por Vue.js, API Flask, SSEventosFacade, ComunicadosDAO e PostgreSQL.
- Inclui um ramo alternativo para titulo vazio.
```

O output correspondente encontra-se em `diagramasativ/04_publicar_comunicado.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_04_publicar_comunicado.png"),
  caption: [Diagrama de atividade para publicar comunicado]
)
```

O diagrama resume o workflow de comunicacao oficial, mostrando a validacao minima exigida antes da publicacao e disponibilizacao global do aviso.

=== Diagrama de atividade para Registar Presencas em Treino

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Registar Presencas em Treino".
Deves seguir as restricoes seguintes:
- O ator principal e o Treinador.
- O fluxo deve passar por Vue.js, API Flask, SSEventosFacade, EventoDAO, Treino e PostgreSQL.
- Deves mostrar a atualizacao do mapa de presencas.
- Inclui um ramo alternativo para treino inexistente ou cancelado.
```

O output correspondente encontra-se em `diagramasativ/05_registar_presencas_treino.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_05_registar_presencas_treino.png"),
  caption: [Diagrama de atividade para registar presencas em treino]
)
```

O diagrama evidencia a dependencia deste caso de uso em relacao ao estado do treino e a atualizacao consistente do mapa de presencas.

=== Diagrama de atividade para Efetuar Convocatoria

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Efetuar Convocatoria".
Deves seguir as restricoes seguintes:
- O ator principal e o Treinador.
- O fluxo deve passar por Vue.js, API Flask, SSOperacoesFacade, EventoDAO, Jogo, Convocatoria e PostgreSQL.
- Deves mostrar a agregacao da Convocatoria ao Jogo e a adicao de convocados.
- Inclui ramos alternativos para lista vazia e jogo invalido.
```

O output correspondente encontra-se em `diagramasativ/06_efetuar_convocatoria.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_06_efetuar_convocatoria.png"),
  caption: [Diagrama de atividade para efetuar convocatoria]
)
```

O diagrama mostra de forma clara a progressao do workflow competitivo, desde a selecao do jogo ate a persistencia da convocatoria.

=== Diagrama de atividade para Responder a Convocatoria

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Responder a Convocatoria".
Deves seguir as restricoes seguintes:
- O ator principal e o Jogador.
- O fluxo deve passar por Vue.js, API Flask, SSOperacoesFacade, EventoDAO, Jogo, Convocatoria, Resposta e PostgreSQL.
- Deves mostrar o registo da resposta no mapa de respostas da Convocatoria.
- Inclui um ramo alternativo para jogo sem convocatoria ativa.
```

O output correspondente encontra-se em `diagramasativ/07_responder_convocatoria.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_07_responder_convocatoria.png"),
  caption: [Diagrama de atividade para responder a convocatoria]
)
```

O diagrama reforca a natureza decisional deste caso de uso, centrando-se na existencia de uma convocatoria ativa e no registo da resposta do atleta.

=== Diagrama de atividade para Registar Resultado do Jogo

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Registar Resultado do Jogo".
Deves seguir as restricoes seguintes:
- O ator principal e o Treinador.
- O fluxo deve passar por Vue.js, API Flask, SSOperacoesFacade, EventoDAO, Jogo e PostgreSQL.
- Deves mostrar a atualizacao do resultado e a sua persistencia.
- Inclui um ramo alternativo para jogo inexistente ou dados invalidos.
```

O output correspondente encontra-se em `diagramasativ/08_registar_resultado_jogo.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_08_registar_resultado_jogo.png"),
  caption: [Diagrama de atividade para registar resultado do jogo]
)
```

O diagrama traduz o fecho do ciclo de um jogo, evidenciando as validacoes de entrada e a atualizacao do historico competitivo.

=== Diagrama de atividade para Disponibilizar Viatura para Boleia

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Disponibilizar Viatura para Boleia".
Deves seguir as restricoes seguintes:
- O ator principal e o Proprietario.
- O fluxo deve passar por Vue.js, API Flask, SSLogisticaFacade, LogisticaDAO, Viatura, Boleia e PostgreSQL.
- Deves mostrar a validacao da viatura e a criacao da Boleia.
- Inclui um ramo alternativo para viatura inexistente ou sem permissao.
```

O output correspondente encontra-se em `diagramasativ/09_disponibilizar_boleia.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_09_disponibilizar_boleia.png"),
  caption: [Diagrama de atividade para disponibilizar viatura para boleia]
)
```

O diagrama explicita a verificacao de legitimidade da viatura antes da criacao da oferta de transporte.

=== Diagrama de atividade para Reservar Lugar em Viatura

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Reservar Lugar em Viatura".
Deves seguir as restricoes seguintes:
- O ator principal e o Jogador.
- O fluxo deve passar por Vue.js, API Flask, SSLogisticaFacade, LogisticaDAO, Boleia e PostgreSQL.
- Deves mostrar a reserva de um passageiro e a atualizacao atomica dos lugares vagos.
- Inclui ramos alternativos para boleia inexistente, boleia cheia ou reserva duplicada.
```

O output correspondente encontra-se em `diagramasativ/10_reservar_lugar_viatura.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_10_reservar_lugar_viatura.png"),
  caption: [Diagrama de atividade para reservar lugar em viatura]
)
```

O diagrama valoriza as regras criticas de lotacao e previne cenarios de reserva repetida ou concorrencia sobre a ultima vaga disponivel.

=== Diagrama de atividade para Cancelar Reserva de Boleia

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Cancelar Reserva de Boleia".
Deves seguir as restricoes seguintes:
- O ator principal e o Jogador.
- O fluxo deve passar por Vue.js, API Flask, SSLogisticaFacade, LogisticaDAO, Boleia e PostgreSQL.
- Deves mostrar a validacao do prazo limite e a remocao do passageiro.
- Inclui um ramo alternativo para limite temporal excedido.
```

O output correspondente encontra-se em `diagramasativ/11_cancelar_reserva_boleia.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_11_cancelar_reserva_boleia.png"),
  caption: [Diagrama de atividade para cancelar reserva de boleia]
)
```

O diagrama reforca a componente temporal da regra de negocio, mostrando claramente a bifurcacao entre cancelamento permitido e cancelamento bloqueado.

=== Diagrama de atividade para Inativar Utilizador

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Inativar Utilizador".
Deves seguir as restricoes seguintes:
- O ator principal e o Presidente.
- O fluxo deve passar por Vue.js, API Flask, SSGestaoFacade, UtilizadorDAO e PostgreSQL.
- Deves mostrar a inativacao logica do utilizador, preservando o historico.
- Inclui um ramo alternativo para utilizador inexistente.
```

O output correspondente encontra-se em `diagramasativ/12_inativar_utilizador.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_12_inativar_utilizador.png"),
  caption: [Diagrama de atividade para inativar utilizador]
)
```

Este diagrama foi acrescentado por ser um caso em que a notacao de atividade representa bem a confirmacao da acao, a alteracao de estado e o bloqueio de acessos futuros.

=== Diagrama de atividade para Editar Evento

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Editar Evento".
Deves seguir as restricoes seguintes:
- O ator principal pode ser Treinador ou Presidente.
- O fluxo deve passar por Vue.js, API Flask, SSEventosFacade, EventoDAO e PostgreSQL.
- O diagrama deve mostrar a validacao dos novos dados e a notificacao dos interessados.
- Inclui ramos alternativos para dados invalidos e conflito de agenda.
```

O output correspondente encontra-se em `diagramasativ/13_editar_evento.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_13_editar_evento.png"),
  caption: [Diagrama de atividade para editar evento]
)
```

O diagrama evidencia um fluxo de correcao iterativo particularmente apropriado para diagramas de atividade, com destaque para a repeticao em caso de erro ou conflito.

=== Diagrama de atividade para Cancelar Evento

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Cancelar Evento".
Deves seguir as restricoes seguintes:
- O ator principal pode ser Treinador ou Presidente.
- O fluxo deve passar por Vue.js, API Flask, SSEventosFacade, EventoDAO e PostgreSQL.
- Deves mostrar a mudanca de estado do evento para cancelado.
- Inclui um ramo alternativo para evento inexistente ou ja cancelado.
```

O output correspondente encontra-se em `diagramasativ/14_cancelar_evento.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_14_cancelar_evento.png"),
  caption: [Diagrama de atividade para cancelar evento]
)
```

Este diagrama foi acrescentado para cobrir explicitamente um fluxo administrativo relevante que depende fortemente de confirmacao, alteracao de estado e notificacao.

=== Diagrama de atividade para Editar Lugares da Viatura

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de atividade para o caso de uso "Editar Lugares da Viatura".
Deves seguir as restricoes seguintes:
- O ator principal e o Proprietario.
- O fluxo deve passar por Vue.js, API Flask, SSLogisticaFacade, LogisticaDAO, Viatura, Boleia e PostgreSQL.
- Deves mostrar a validacao da nova capacidade face aos passageiros ja confirmados.
- Inclui um ramo alternativo para capacidade insuficiente ou falta de permissao.
```

O output correspondente encontra-se em `diagramasativ/15_editar_lugares_viatura.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/act_15_editar_lugares_viatura.png"),
  caption: [Diagrama de atividade para editar lugares da viatura]
)
```

O diagrama torna explicita a regra central deste caso de uso: a nova capacidade da viatura nao pode invalidar reservas ja confirmadas.

Em suma, o conjunto de diagramas de atividade agora produzido complementa os diagramas de classes, de sequencia e de componentes anteriormente preparados, reforcando a descricao dos workflows e das regras de negocio mais importantes do sistema. Estes diagramas permitem ainda responder melhor a uma perspetiva de avaliacao centrada na logica processual dos casos de uso.
