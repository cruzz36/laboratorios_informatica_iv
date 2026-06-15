# Diagramas de Sequencia

Esta pasta contem os diagramas de sequencia em Mermaid para os fluxos dinamicos essenciais do projeto **O Caderno do Quim**.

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
12. `texto_para_relatorio.typ`

## Criterio de selecao

Os diagramas escolhidos cobrem:

- a autenticacao e o principal fluxo de gestao de utilizadores;
- os fluxos dinamicos mais relevantes de planeamento e comunicacao;
- o nucleo do subsistema de operacoes desportivas;
- os fluxos principais e as regras criticas do subsistema de logistica.

Os casos de uso estritamente consultivos ou CRUD muito proximos destes fluxos podem ser derivados diretamente dos diagramas ja produzidos, sem perda de cobertura arquitetural.
