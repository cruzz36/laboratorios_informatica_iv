# Diagramas de Componentes

Esta pasta contem os diagramas de componentes preparados para complementar a documentacao arquitetural do projeto **O Caderno do Quim**.

Cada ficheiro `.mmd` pode ser aberto diretamente no `mermaid.live`.

## Ficheiros disponiveis

1. `01_arquitetura_global_sistema.mmd`
2. `02_componentes_backend_logico.mmd`
3. `03_componentes_gestao_utilizadores.mmd`
4. `04_componentes_eventos_operacoes.mmd`
5. `05_componentes_logistica_transportes.mmd`
6. `texto_para_relatorio.typ`
7. `verificacao_final.md`

## Criterio de selecao

Os diagramas foram escolhidos para cobrir:

- a arquitetura global do sistema e a sua infraestrutura;
- a decomposicao logica do backend por interfaces, facades e DAO;
- os principais agrupamentos funcionais do sistema;
- a relacao entre os subsistemas estabilizados e a persistencia em PostgreSQL.

O conjunto foi mantido compacto para evitar repeticao excessiva face aos diagramas de classes e de sequencia ja produzidos.
