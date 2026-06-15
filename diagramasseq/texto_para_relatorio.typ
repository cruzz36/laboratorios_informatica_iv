// Este ficheiro foi preparado para ser inserido no relatorio
// apos a heading "== Diagramas de sequencia e componentes necessarios".
// Os caminhos das figuras assumem que os diagramas serao exportados
// posteriormente para PNG e colocados em "relatorio/images/".

Com o intuito de representar o comportamento dinamico do sistema e explicitar a colaboracao entre a camada de apresentacao, a API Web, as fachadas, os objetos de dominio e os mecanismos de persistencia, procedemos a geracao de um conjunto de diagramas de sequencia assistidos por LLM. Para manter coerencia com a arquitetura de 3 camadas anteriormente definida, todos os diagramas seguem a mesma estrutura base: o ator interage com a aplicacao *Vue.js*, que comunica com a *API Flask*; esta delega o comportamento para a *Facade* do subsistema respetivo, que por sua vez recorre aos *DAO* e objetos de dominio necessarios para persistir ou recuperar informacao do *PostgreSQL*.

Os diagramas produzidos focam-se nos fluxos dinamicos essenciais do sistema, cobrindo os subsistemas de gestao de utilizadores, eventos e comunicacao, operacoes desportivas e logistica de transportes. Optou-se por nao repetir diagramas quase identicos para operacoes puramente consultivas ou CRUD triviais, uma vez que o seu comportamento pode ser inferido diretamente a partir dos cenarios principais aqui documentados.

=== Diagrama de sequencia para Autenticar no Sistema

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Autenticar no Sistema".
Deves seguir as restricoes seguintes:
- Segue a arquitetura de 3 camadas ja definida para "O Caderno do Quim".
- O front-end e uma aplicacao Vue.js e o backend e uma API Flask.
- A API deve comunicar com a SSGestaoFacade, que por sua vez utiliza o UtilizadorDAO.
- Deves representar o ator, a interface, a API, a fachada, o DAO e a base de dados PostgreSQL.
- Inclui um ramo alternativo para credenciais invalidas ou conta inativa.
```

O output correspondente encontra-se em `diagramasseq/01_autenticar_no_sistema.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_01_autenticar_no_sistema.png"),
  caption: [Diagrama de sequencia para autenticar no sistema]
)
```

O diagrama evidencia a validacao das credenciais na camada de gestao, bem como o retorno do estado de autenticacao para a interface, incluindo o fluxo alternativo para falha de login.

=== Diagrama de sequencia para Registar Novo Jogador

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Registar Novo Jogador".
Deves seguir as restricoes seguintes:
- O ator principal e o Presidente.
- O fluxo deve passar por Vue.js, API Flask, SSGestaoFacade, UtilizadorDAO e PostgreSQL.
- Deves considerar a criacao de uma entidade Jogador com os dados base e contacto de emergencia.
- Inclui ramos alternativos para dados obrigatorios em falta e duplicacao de registo.
```

O output correspondente encontra-se em `diagramasseq/02_registar_novo_jogador.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_02_registar_novo_jogador.png"),
  caption: [Diagrama de sequencia para registar novo jogador]
)
```

Este diagrama mostra a validacao dos dados fornecidos pelo Presidente, a verificacao de duplicados e a persistencia do novo jogador, incluindo o tratamento dos principais fluxos de excecao.

=== Diagrama de sequencia para Criar Evento

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Criar Evento".
Deves seguir as restricoes seguintes:
- O ator principal pode ser Treinador ou Presidente; usa Treinador para o cenario principal.
- O fluxo deve passar por Vue.js, API Flask, SSEventosFacade, EventoDAO e PostgreSQL.
- O diagrama deve mostrar a validacao de conflitos de horario/local antes da persistencia.
- Deves representar a criacao de um Evento, que pode ser Treino ou Jogo.
- Inclui um ramo alternativo para conflito de agenda.
```

O output correspondente encontra-se em `diagramasseq/03_criar_evento.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_03_criar_evento.png"),
  caption: [Diagrama de sequencia para criar evento]
)
```

O diagrama descreve o processo de criacao de um evento no calendario, destacando a validacao previa de conflitos na agenda antes de efetuar a persistencia.

=== Diagrama de sequencia para Publicar Comunicado

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Publicar Comunicado".
Deves seguir as restricoes seguintes:
- O ator principal e o Presidente.
- O fluxo deve passar por Vue.js, API Flask, SSEventosFacade, ComunicadosDAO e PostgreSQL.
- Inclui um ramo alternativo para titulo vazio.
```

O output correspondente encontra-se em `diagramasseq/04_publicar_comunicado.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_04_publicar_comunicado.png"),
  caption: [Diagrama de sequencia para publicar comunicado]
)
```

Este diagrama representa o fluxo dinamico da criacao de comunicados oficiais, reforcando a existencia de um canal de comunicacao formal alternativo aos grupos de WhatsApp.

=== Diagrama de sequencia para Registar Presencas em Treino

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Registar Presencas em Treino".
Deves seguir as restricoes seguintes:
- O ator principal e o Treinador.
- O fluxo deve passar por Vue.js, API Flask, SSEventosFacade, EventoDAO, Treino e PostgreSQL.
- Deves mostrar a atualizacao do mapa de presencas de um Treino.
- Inclui um ramo alternativo para treino inexistente ou cancelado.
```

O output correspondente encontra-se em `diagramasseq/05_registar_presencas_treino.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_05_registar_presencas_treino.png"),
  caption: [Diagrama de sequencia para registar presencas em treino]
)
```

O diagrama torna explicita a forma como o sistema atualiza o conjunto de presencas associado a um treino concreto, preservando a coerencia com o modelo de dominio e com o `EventoDAO`.

=== Diagrama de sequencia para Efetuar Convocatoria

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Efetuar Convocatoria".
Deves seguir as restricoes seguintes:
- O ator principal e o Treinador.
- O fluxo deve passar por Vue.js, API Flask, SSOperacoesFacade, EventoDAO, Jogo, Convocatoria e PostgreSQL.
- Deves mostrar a agregacao da Convocatoria ao Jogo e a adicao de convocados.
- Inclui ramos alternativos para lista vazia e jogo invalido.
```

O output correspondente encontra-se em `diagramasseq/06_efetuar_convocatoria.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_06_efetuar_convocatoria.png"),
  caption: [Diagrama de sequencia para efetuar convocatoria]
)
```

Este diagrama detalha o comportamento nuclear do subsistema de operacoes desportivas, evidenciando a criacao da convocatoria e a sua associacao a um jogo persistido no `EventoDAO`.

=== Diagrama de sequencia para Responder a Convocatoria

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Responder a Convocatoria".
Deves seguir as restricoes seguintes:
- O ator principal e o Jogador.
- O fluxo deve passar por Vue.js, API Flask, SSOperacoesFacade, EventoDAO, Jogo, Convocatoria, Resposta e PostgreSQL.
- Deves mostrar o registo da resposta no mapa de respostas da Convocatoria.
- Inclui um ramo alternativo para jogo sem convocatoria ativa.
```

O output correspondente encontra-se em `diagramasseq/07_responder_convocatoria.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_07_responder_convocatoria.png"),
  caption: [Diagrama de sequencia para responder a convocatoria]
)
```

O diagrama descreve a atualizacao da disponibilidade do jogador atraves do registo de uma `Resposta`, refletindo a agregacao existente entre `Convocatoria`, `Resposta` e `Jogador`.

=== Diagrama de sequencia para Registar Resultado do Jogo

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Registar Resultado do Jogo".
Deves seguir as restricoes seguintes:
- O ator principal e o Treinador.
- O fluxo deve passar por Vue.js, API Flask, SSOperacoesFacade, EventoDAO, Jogo e PostgreSQL.
- Deves mostrar a atualizacao do resultado do Jogo e a sua persistencia.
- Inclui um ramo alternativo para jogo inexistente.
```

O output correspondente encontra-se em `diagramasseq/08_registar_resultado_jogo.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_08_registar_resultado_jogo.png"),
  caption: [Diagrama de sequencia para registar resultado do jogo]
)
```

Este diagrama representa o fecho do ciclo desportivo de um jogo, mostrando a alteracao do estado do objeto `Jogo` e a respetiva persistencia no sistema.

=== Diagrama de sequencia para Disponibilizar Viatura para Boleia

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Disponibilizar Viatura para Boleia".
Deves seguir as restricoes seguintes:
- O ator principal e o Proprietario.
- O fluxo deve passar por Vue.js, API Flask, SSLogisticaFacade, LogisticaDAO, Viatura, Boleia e PostgreSQL.
- Deves mostrar a validacao da viatura e a criacao da Boleia.
- Inclui um ramo alternativo para viatura inexistente ou sem permissao.
```

O output correspondente encontra-se em `diagramasseq/09_disponibilizar_boleia.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_09_disponibilizar_boleia.png"),
  caption: [Diagrama de sequencia para disponibilizar viatura para boleia]
)
```

O diagrama mostra a criacao de uma nova `Boleia` a partir de uma `Viatura` validada, mantendo a separacao entre logica de dominio e persistencia concentrada no `LogisticaDAO`.

=== Diagrama de sequencia para Reservar Lugar em Viatura

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Reservar Lugar em Viatura".
Deves seguir as restricoes seguintes:
- O ator principal e o Jogador.
- O fluxo deve passar por Vue.js, API Flask, SSLogisticaFacade, LogisticaDAO, Boleia e PostgreSQL.
- Deves mostrar a reserva de um passageiro e a atualizacao atomica dos lugares vagos.
- Inclui ramos alternativos para boleia inexistente e viatura cheia.
```

O output correspondente encontra-se em `diagramasseq/10_reservar_lugar_viatura.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_10_reservar_lugar_viatura.png"),
  caption: [Diagrama de sequencia para reservar lugar em viatura]
)
```

Este diagrama explicita a regra critica de decremento atomico dos lugares vagos, indispensavel para evitar reservas concorrentes sobre o ultimo lugar disponivel.

=== Diagrama de sequencia para Cancelar Reserva de Boleia

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de sequencia para o caso de uso "Cancelar Reserva de Boleia".
Deves seguir as restricoes seguintes:
- O ator principal e o Jogador.
- O fluxo deve passar por Vue.js, API Flask, SSLogisticaFacade, LogisticaDAO, Boleia e PostgreSQL.
- Deves mostrar a validacao do prazo limite e a remocao do passageiro.
- Inclui um ramo alternativo para limite temporal excedido.
```

O output correspondente encontra-se em `diagramasseq/11_cancelar_reserva_boleia.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/seq_11_cancelar_reserva_boleia.png"),
  caption: [Diagrama de sequencia para cancelar reserva de boleia]
)
```

O diagrama evidencia a regra temporal associada ao cancelamento da reserva, bem como a reposicao do lugar vago apos a remocao do passageiro.

Em suma, o conjunto de diagramas de sequencia agora produzido complementa os diagramas de classes anteriormente definidos, descrevendo o comportamento dinamico dos principais casos de uso do sistema e tornando mais clara a colaboracao entre os componentes que virao a ser implementados. A elaboracao dos diagramas de componentes sera efetuada posteriormente, com base nesta mesma estrutura arquitetural.
