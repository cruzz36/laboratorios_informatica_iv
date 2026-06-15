// Este ficheiro foi preparado para ser inserido no relatorio
// apos a secao dos diagramas de sequencia.
// Os caminhos das figuras assumem que os diagramas serao exportados
// posteriormente para PNG e colocados em "relatorio/images/".

Com o intuito de complementar a descricao estrutural e comportamental do sistema, procedemos tambem a elaboracao de um conjunto de diagramas de componentes assistidos por LLM. Estes diagramas permitem representar a organizacao modular do sistema, a forma como as responsabilidades se encontram distribuidas entre as diversas partes da aplicacao e as dependencias existentes entre os componentes logicos e fisicos da solucao proposta.

Os diagramas agora produzidos seguem a arquitetura de 3 camadas anteriormente definida e procuram manter coerencia com os diagramas de classes e de sequencia ja descritos. Foram identificados como essenciais um diagrama global da arquitetura do sistema, um diagrama logico do backend e tres diagramas de detalhe correspondentes aos principais agrupamentos funcionais estabilizados: gestao de utilizadores, eventos e operacoes desportivas, e logistica de transportes.

=== Diagrama de componentes para a arquitetura global do sistema

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de componentes para a arquitetura global do sistema "O Caderno do Quim".
Deves seguir as restricoes seguintes:
- O sistema deve respeitar a arquitetura de 3 camadas ja definida.
- A camada de apresentacao e uma aplicacao Vue.js executada no browser.
- O backend e uma API Flask executada com Gunicorn num Raspberry Pi.
- O acesso externo deve passar por Cloudflare Tunnel.
- A persistencia deve ser efetuada em PostgreSQL.
- Deves explicitar tambem o mecanismo de backup com cron, pg_dump, rclone e armazenamento cloud.
```

O output correspondente encontra-se em `diagramascomp/01_arquitetura_global_sistema.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/comp_01_arquitetura_global_sistema.png"),
  caption: [Diagrama de componentes para a arquitetura global do sistema]
)
```

O diagrama representa a composicao fisica e de infraestrutura da solucao, mostrando a relacao entre a aplicacao Web, o canal de exposicao seguro por Cloudflare Tunnel, o backend Flask executado com Gunicorn, a base de dados PostgreSQL e o mecanismo de backup remoto.

=== Diagrama de componentes para a organizacao logica do backend

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de componentes para a organizacao logica do backend do sistema.
Deves seguir as restricoes seguintes:
- O backend deve expor uma API Flask.
- A API deve depender dos interfaces dos quatro subsistemas: gestao, eventos, operacoes e logistica.
- Cada subsistema deve ser representado pela respetiva Facade.
- Deves explicitar os DAO utilizados por cada subsistema.
- O EventoDAO deve ser partilhado entre SSEventosFacade e SSOperacoesFacade.
- A persistencia final deve apontar para PostgreSQL.
```

O output correspondente encontra-se em `diagramascomp/02_componentes_backend_logico.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/comp_02_componentes_backend_logico.png"),
  caption: [Diagrama de componentes para a organizacao logica do backend]
)
```

Este diagrama sintetiza a decomposicao modular do backend, explicitando a separacao entre API, interfaces dos subsistemas, fachadas de logica de negocio, mecanismos de persistencia e base de dados.

=== Diagrama de componentes para o subsistema de gestao de utilizadores

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de componentes para o subsistema de gestao de utilizadores.
Deves seguir as restricoes seguintes:
- Deves representar os endpoints de autenticacao e gestao de utilizadores da API Flask.
- O subsistema deve expor o interface ISSGestao e ser implementado por SSGestaoFacade.
- A persistencia deve ser feita atraves de UtilizadorDAO sobre PostgreSQL.
- Deves representar o dominio central Utilizador e as especializacoes Jogador, Treinador e Presidente como componente de dominio.
```

O output correspondente encontra-se em `diagramascomp/03_componentes_gestao_utilizadores.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/comp_03_componentes_gestao_utilizadores.png"),
  caption: [Diagrama de componentes para o subsistema de gestao de utilizadores]
)
```

O diagrama evidencia a organizacao do subsistema responsavel por autenticacao, pesquisa, registo, edicao e inativacao de utilizadores, destacando a fachada de negocio e o componente de persistencia associado.

=== Diagrama de componentes para os subsistemas de eventos, comunicacao e operacoes desportivas

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de componentes para os subsistemas de eventos/comunicacao e operacoes desportivas.
Deves seguir as restricoes seguintes:
- Deves representar os endpoints da API Flask para eventos, comunicados e operacoes desportivas.
- O subsistema de eventos deve expor ISSEventos e ser implementado por SSEventosFacade.
- O subsistema de operacoes deve expor ISSOperacoes e ser implementado por SSOperacoesFacade.
- SSEventosFacade e SSOperacoesFacade devem partilhar o EventoDAO.
- Deves explicitar tambem o ComunicadosDAO e os principais componentes de dominio: Evento, Treino, Jogo, Convocatoria, Resposta e Comunicado.
```

O output correspondente encontra-se em `diagramascomp/04_componentes_eventos_operacoes.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/comp_04_componentes_eventos_operacoes.png"),
  caption: [Diagrama de componentes para eventos, comunicacao e operacoes desportivas]
)
```

Este diagrama torna explicita a relacao entre os componentes de calendario, comunicados e operacoes competitivas, bem como a partilha do `EventoDAO` entre os dois subsistemas que manipulam objetos `Jogo` e `Treino`.

=== Diagrama de componentes para o subsistema de logistica de transportes

#align(center)[
  *Prompt*
]

```
Deves produzir um diagrama de componentes para o subsistema de logistica de transportes.
Deves seguir as restricoes seguintes:
- Deves representar os endpoints da API Flask para consulta, oferta, reserva e cancelamento de boleias.
- O subsistema deve expor ISSLogistica e ser implementado por SSLogisticaFacade.
- A persistencia deve ser centralizada em LogisticaDAO.
- Deves explicitar os principais componentes de dominio: Viatura e Boleia.
- O armazenamento final deve ser PostgreSQL.
```

O output correspondente encontra-se em `diagramascomp/05_componentes_logistica_transportes.mmd`. Apos exportacao para imagem, recomenda-se a seguinte insercao:

```typ
#figure(
  image("../images/comp_05_componentes_logistica_transportes.png"),
  caption: [Diagrama de componentes para o subsistema de logistica de transportes]
)
```

O diagrama representa a organizacao modular da logistica, desde os endpoints da API ate ao componente de persistencia, explicando a forma como as regras de oferta, reserva e cancelamento de boleias se encontram encapsuladas.
Adotou-se aqui a nomenclatura final `LogisticaDAO`, por ser a mais coerente com a versao consolidada dos subsistemas e por agregar, num unico ponto de persistencia, a gestao de `Viatura` e `Boleia`.

Em suma, o conjunto de diagramas de componentes agora produzido complementa os diagramas de classes e de sequencia anteriormente elaborados, permitindo descrever a estrutura modular da solucao de forma coerente com a arquitetura global escolhida e com os requisitos funcionais e nao funcionais ja definidos.
