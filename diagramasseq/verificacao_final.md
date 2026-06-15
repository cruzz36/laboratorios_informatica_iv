# Verificacao Final

## Objetivo

Este ficheiro resume a verificacao final dos diagramas de sequencia agora produzidos e a sua coerencia com o restante trabalho.

## Fontes cruzadas

Foram comparados:

- o contexto final do projeto em `contexto_os_beiros.md`;
- os casos de uso finais em `relatório/chapters/use_cases_v2.typ`;
- a descricao arquitetural em `relatório/chapters/chapter2_v2.typ`;
- os diagramas estruturais existentes em `relatório/images/`;
- os diagramas normalizados por subsistema em `diagramas/`.

## Coerencias confirmadas

- A arquitetura seguida nos diagramas de sequencia e consistente com o modelo de 3 camadas:
  `Vue.js -> API Flask -> Facade -> DAO -> PostgreSQL`.
- O conjunto de diagramas cobre os 4 subsistemas principais normalizados em `diagramas/`:
  gestao, eventos/comunicacao, operacoes desportivas e logistica.
- A distribuicao de responsabilidades foi estabilizada da seguinte forma:
  - `SSGestaoFacade` para autenticacao e registo/gestao de utilizadores;
  - `SSEventosFacade` para calendario, comunicados e presencas em treino;
  - `SSOperacoesFacade` para convocatorias, respostas e resultado do jogo;
  - `SSLogisticaFacade` para oferta, reserva e cancelamento de boleias.
- Os diagramas selecionados cobrem os fluxos dinamicos mais relevantes e as regras de negocio criticas:
  autenticacao, validacao de duplicados, conflitos de agenda, convocatoria, resposta, resultado, lotacao e prazo de cancelamento.

## Ambiguidades herdadas do material base

Existem duas ambiguidades menores no material original que nao impedem a utilizacao dos diagramas produzidos:

1. `registarResultado(...)` aparece associado quer ao subsistema de eventos quer ao de operacoes desportivas.
   Para estabilizar a modelacao dinamica, este comportamento foi colocado em `SSOperacoesFacade`,
   por estar mais proximo dos restantes fluxos competitivos (`Convocatoria` e `Resposta`).

2. O caso de uso `Consultar Contacto de Emergencia` existe no levantamento funcional, mas nao surge
   explicitado como operacao propria na API/Facade textual dos ficheiros em `diagramas/`.
   Por essa razao, nao foi produzido um diagrama de sequencia autonomo para esse caso, dado que ele
   pode ser entendido como uma variante consultiva sobre o subsistema de gestao.

## Observacoes de consistencia

- O diagrama `01_autenticar_no_sistema.mmd` foi ajustado para nao assumir detalhes de sessao ou token
  que nao estejam completamente estabilizados nos restantes artefactos.
- Os prompts do ficheiro `texto_para_relatorio.typ` foram normalizados para seguirem o estilo textual
  ja usado no relatório, sem referenciar diretamente Mermaid.
- Nao foram detetadas contradicoes graves entre os diagramas de sequencia produzidos e os casos de uso finais.

## Conclusao

O conteudo agora presente em `diagramasseq/` encontra-se coerente com a versao final do trabalho e pode
ser usado como base para:

- exportacao de diagramas para imagem;
- insercao no relatorio;
- posterior elaboracao dos diagramas de componentes.
