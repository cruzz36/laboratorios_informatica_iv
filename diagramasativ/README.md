# Diagramas de Atividade

Esta pasta contem os diagramas de atividade preparados para complementar a documentacao dinamica do projeto **O Caderno do Quim**.

Cada ficheiro `.mmd` pode ser aberto diretamente no `mermaid.live`. No topo de cada ficheiro existe um bloco de comentarios `%%` com o prompt sugerido para justificar a geracao do diagrama no relatorio.

## Ficheiros disponiveis

1. `01_autenticar_no_sistema.mmd`
2. `02_registar_novo_jogador.mmd`
3. `03_criar_evento.mmd`
4. `04_publicar_comunicado.mmd`
5. `05_registar_presencas_treino.mmd`
6. `06_efetuar_convocatoria.mmd`
7. `07_responder_convocatoria.mmd`
8. `08_registar_resultado_jogo.mmd`
9. `09_disponibilizar_boleia.mmd`
10. `10_reservar_lugar_viatura.mmd`
11. `11_cancelar_reserva_boleia.mmd`
12. `12_inativar_utilizador.mmd`
13. `13_editar_evento.mmd`
14. `14_cancelar_evento.mmd`
15. `15_editar_lugares_viatura.mmd`
16. `texto_para_relatorio.typ`
17. `verificacao_final.md`

## Criterio de selecao

Os primeiros 11 diagramas correspondem diretamente aos fluxos ja cobertos em `diagramasseq/`, agora convertidos para uma notacao de atividade mais centrada em workflow, validacoes e pontos de decisao.

Foram ainda acrescentados 4 diagramas adicionais:

- `12_inativar_utilizador.mmd`
- `13_editar_evento.mmd`
- `14_cancelar_evento.mmd`
- `15_editar_lugares_viatura.mmd`

Estas adicoes reforcam a cobertura de cenarios em que os diagramas de atividade sao particularmente uteis, nomeadamente operacoes de alteracao, cancelamento e validacao de regras de negocio.
