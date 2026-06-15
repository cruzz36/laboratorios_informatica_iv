# Verificacao Final

## Objetivo

Este ficheiro resume a verificacao final dos diagramas de atividade produzidos e a sua coerencia com o restante trabalho.

## Fontes cruzadas

Foram comparados:

- o contexto final do projeto em `contexto_os_beiros.md`;
- os casos de uso finais em `relatorio/chapters/use_cases_v2.typ`;
- a descricao arquitetural em `relatorio/chapters/chapter2_v2.typ`;
- os diagramas normalizados por subsistema em `diagramas/`;
- os diagramas de sequencia em `diagramasseq/`;
- os diagramas de componentes em `diagramascomp/`.

## Coerencias confirmadas

- Os diagramas de atividade mantem a mesma organizacao funcional usada nos diagramas de sequencia:
  gestao, eventos/comunicacao, operacoes desportivas e logistica.
- Os primeiros 11 diagramas correspondem diretamente aos fluxos ja estabilizados em `diagramasseq/`.
- As responsabilidades arquiteturais mantiveram-se coerentes:
  - `SSGestaoFacade` para autenticacao e gestao de utilizadores;
  - `SSEventosFacade` para eventos, comunicados e estados de treino;
  - `SSOperacoesFacade` para convocatoria, resposta e resultado;
  - `SSLogisticaFacade` para oferta, reserva, cancelamento e ajuste de boleias.
- A persistencia continua alinhada com os DAO finais normalizados:
  `UtilizadorDAO`, `EventoDAO`, `ComunicadosDAO` e `LogisticaDAO`.

## Diagramas adicionais introduzidos

Foram acrescentados quatro diagramas que nao existiam em `diagramasseq/`:

1. `12_inativar_utilizador.mmd`
2. `13_editar_evento.mmd`
3. `14_cancelar_evento.mmd`
4. `15_editar_lugares_viatura.mmd`

Estas adicoes foram consideradas justificadas porque a notacao de atividade representa com especial clareza:

- ciclos de correcao de dados;
- validacoes de permissao e capacidade;
- confirmacoes de acoes destrutivas;
- mudancas de estado seguidas de notificacao.

## Ambiguidades herdadas do material base

Mantem-se tres ambiguidades controladas no material original:

1. `registarResultado(...)` surge repartido entre eventos e operacoes desportivas em diferentes artefactos.
   Para manter coerencia com `diagramasseq/` e com a normalizacao mais recente, o fluxo foi mantido em `SSOperacoesFacade`.

2. O caso de uso `Consultar Contacto de Emergencia` continua sem estar explicitado como operacao propria na API textual dos ficheiros de subsistema.
   Por essa razao, nao foi criado um diagrama de atividade autonomo para esse caso.

3. O material antigo alterna entre `BoleiaDAO` e `LogisticaDAO`.
   Nos diagramas de atividade foi mantida a nomenclatura final `LogisticaDAO`, por ser a mais coerente com `contexto_os_beiros.md` e `diagramas/subsistemalogisticatransporte.md`.

## Conclusao

O conteudo agora presente em `diagramasativ/` encontra-se coerente com:

- o contexto final do projeto;
- os casos de uso finais;
- os subsistemas normalizados;
- os diagramas de sequencia;
- os diagramas de componentes.

Estes diagramas podem ser usados como complemento direto do relatorio, sobretudo para reforcar a leitura processual e decisional dos principais casos de uso.
