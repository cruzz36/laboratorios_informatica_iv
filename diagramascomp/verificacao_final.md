# Verificacao Final

## Objetivo

Este ficheiro resume a verificacao final dos diagramas de componentes produzidos e a sua coerencia com o restante trabalho.

## Fontes cruzadas

Foram comparados:

- o contexto final do projeto em `contexto_os_beiros.md`;
- os casos de uso finais em `relatório/chapters/use_cases_v2.typ`;
- a descricao arquitetural em `relatório/chapters/chapter2_v2.typ`;
- os diagramas estruturais em `diagramas/`;
- os diagramas de sequencia em `diagramasseq/`.

## Coerencias confirmadas

- O conjunto de diagramas respeita a arquitetura de 3 camadas descrita no relatorio.
- O diagrama global inclui os componentes fisicos e de infraestrutura referidos no texto arquitetural:
  Vue.js, Flask, Gunicorn, Raspberry Pi, Cloudflare Tunnel, PostgreSQL e backup remoto.
- O diagrama logico do backend esta alinhado com os quatro subsistemas estabilizados:
  `ISSGestao`, `ISSEventos`, `ISSOperacoes` e `ISSLogistica`.
- A partilha do `EventoDAO` entre `SSEventosFacade` e `SSOperacoesFacade` foi mantida,
  por estar explicitada no material de normalizacao dos subsistemas.
- O subsistema de logistica manteve um unico DAO, coerente com a modelacao final.

## Alinhamento com os diagramas de sequencia

- Os componentes usados nos diagramas de sequencia possuem correspondencia direta nos diagramas agora produzidos.
- Os diagramas `03_componentes_gestao_utilizadores.mmd`,
  `04_componentes_eventos_operacoes.mmd` e
  `05_componentes_logistica_transportes.mmd`
  servem de suporte estrutural direto aos fluxos documentados em `diagramasseq/`.
- Nao foram introduzidos componentes novos que contradigam os cenarios dinamicos ja modelados.

## Ambiguidades herdadas do material base

Mantem-se uma ambiguidade controlada no material original:

1. A fronteira entre eventos e operacoes desportivas nao e absolutamente rigida,
   sobretudo no que diz respeito ao tratamento de `Jogo` e `registarResultado`.
   Para estabilizar os diagramas de componentes, optou-se por um diagrama conjunto
   para `eventos/comunicacao` e `operacoes desportivas`,
   evidenciando a partilha de `EventoDAO`.

2. O material base nao e totalmente uniforme na nomenclatura do DAO da logistica:
   em partes de `chapter2_v2.typ` surge `BoleiaDAO`, enquanto a versao consolidada
   em `contexto_os_beiros.md` e `diagramas/subsistemalogisticatransporte.md`
   estabiliza `LogisticaDAO`.
   Nos diagramas de componentes adotou-se `LogisticaDAO`, por ser a formulacao final
   mais abrangente para `Viatura` e `Boleia`.

3. O texto arquitetural refere `SQLAlchemy (ORM)` como tecnologia de persistencia.
   Nos diagramas de componentes foi usado o atalho `DAO -> PostgreSQL`,
   porque o objetivo aqui e representar a modularizacao logica e nao o detalhe
   de implementacao interno de cada DAO.
   Assim, a existencia do ORM permanece coerente como detalhe tecnologico subjacente,
   sem obrigar a multiplicar componentes de baixo nivel.

## Conclusao

O conteudo agora presente em `diagramascomp/` encontra-se coerente com:

- o contexto final do projeto;
- os subsistemas normalizados em `diagramas/`;
- os diagramas de sequencia ja produzidos;
- a arquitetura global descrita no relatorio.

Estes diagramas podem ser usados como base direta para a secao de componentes do relatorio.
