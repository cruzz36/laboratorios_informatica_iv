#let azul = rgb("#2E75B6")
#let azul_escuro = rgb("#1F3864")
#let azul_claro = rgb("#EBF3FB")
#let branco = white

// Estilo de cabeçalho de tabela
#let thead(..cols) = table.header(
  ..cols.pos().map(c =>
    table.cell(fill: azul)[
      #text(fill: branco, weight: "bold", size: 10pt)[#c]
    ]
  )
)

// Linha alternada
#let trow(i, ..cells) = {
  let bg = if calc.odd(i) { azul_claro } else { branco }
  cells.pos().map(c =>
    table.cell(fill: bg)[#text(size: 10pt)[#c]]
  )
}

#let caption_text(t) = align(center)[
  #text(style: "italic", size: 9pt, fill: rgb("#555555"))[#t]
]



= Verificação, Validação e Avaliação da Qualidade do Software Produzido


Este capítulo documenta o processo de verificação e validação do sistema "O Caderno do Quim", desenvolvido para o S.C. Os Beirões. O objetivo é demonstrar que o software produzido satisfaz os requisitos funcionais e não funcionais especificados, com recurso a testes automatizados gerados e executados com apoio de LLM, a uma pipeline de CI/CD integrada no GitHub Actions, e a uma avaliação de qualidade segundo a norma ISO/IEC 25010.
O processo iterativo de testes foi central neste capítulo: a pipeline falhou na primeira tentativa de execução e foi corrigida com base na análise do erro, demonstrando a utilidade do ciclo de feedback contínuo entre desenvolvimento e integração.

== Estratégia de Testes

A estratégia de testes adotada foi gerada com apoio de LLM e ajustada pela equipa com base nas especificidades do sistema. O prompt utilizado foi o seguinte:

#align(center)[
*Prompt*
]

```
Com base nos requisitos funcionais RF01-RF16 e na arquitetura de 3 camadas
definida para o sistema 'O Caderno do Quim', define uma estratégia de testes.
Baseia-te em Ian Sommerville e na norma ISO/IEC 25010. Identifica os tipos
de testes a realizar (unitários, integração, sistema e aceitação), justificando cada um.
```

Com base na resposta do LLM, a equipa adotou quatro níveis de teste, justificados a seguir:

*Testes Unitários (DAO)*: Validam o comportamento isolado de cada DAO — EventoDAO, UtilizadorDAO, ComunicadoDAO e BoleiaDAO — verificando operações de inserção, leitura, remoção e limpeza diretamente sobre a base de dados PostgreSQL.

*Testes de Integração por Facade*: Verificam a colaboração entre subsistemas (SSGestaoFacade, SSEventosFacade, SSLogisticaFacade e BeiroesLNFacade), assegurando que as dependências entre entidades — como a Foreign Key entre Jogador e Convocatória - são corretamente geridas.

*Testes de Sistema via API REST*: Testam o fluxo completo do sistema através dos endpoints HTTP do servidor Flask (web_server.py), simulando o comportamento real de um cliente como a aplicação Vue.js.

*Testes de Aceitação*: Cenários baseados nos casos de uso UC1-UC18, simulando o fluxo de utilização pelos stakeholders reais: o Sr. Quim (Presidente) e o Mister Zé (Treinador).

Esta estratégia alinha-se com o modelo em V de Sommerville, onde cada nível de teste corresponde a um artefacto de especificação, e com as características de Fiabilidade e Manutenibilidade definidas na ISO/IEC 25010.

== Pipeline de CI/CD e Integração com GitHub Actions

Para garantir a execução automática dos testes a cada alteração de código, foi configurada uma pipeline de CI/CD no GitHub Actions. Esta pipeline foi concebida para correr no Raspberry Pi como self-hosted runner, integrando os testes diretamente no processo de deployment.

=== Configuração da Pipeline

O ficheiro de configuração da pipeline (ci_cd.yml) define duas tarefas: test e deploy. A tarefa de deploy só é executada se os testes passarem e apenas no branch main.

Esta configuração foi posteriormente simplificada para delegar a lógica de teste e deployment ao script local_deploy.sh, que corre diretamente no Raspberry Pi.

=== Script de Deployment

O script local_deploy.sh é o núcleo do processo de CI/CD. Executa as seguintes fases em sequência:

- Carregamento das variáveis de ambiente a partir do ficheiro .env protegido em ~/beiroes_configs/
- Arranque da base de dados PostgreSQL via Docker e espera ativa até estar disponível
- Criação de ambiente virtual Python e instalação de dependências
- Execução dos testes automatizados sobre a base de dados de teste (DB_NAME=beiroes_test)
- Deployment da aplicação em produção (DB_NAME=caderno_quim) via docker-compose
- População inicial da base de dados via populate_database.py

A separação entre a base de dados de teste (beiroes_test) e a de produção (caderno_quim) garante que os testes nunca afetam dados reais do clube.

=== Primeira Tentativa Falhada e Correção

Na primeira execução da pipeline, o job falhou. A causa identificada foi uma incompatibilidade entre o ambiente de CI (ubuntu-latest com postgres em contentor) e o script de testes, que assumia uma ligação local ao PostgreSQL sem aguardar o serviço estar disponível. Adicionalmente, o script pytest não encontrava o módulo correto porque o PYTHONPATH não estava definido.

A correção aplicada foi:
-	Mover a lógica de testes para o local_deploy.sh, que controla explicitamente o arranque da base de dados com um loop de espera (pg_isready)
-	Definir explicitamente ``` PYTHONPATH=$(pwd)/backend/app antes de correr os testes```
-	Usar o runner self-hosted (Raspberry Pi) em vez do ubuntu-latest, eliminando a necessidade de configurar o serviço PostgreSQL no ambiente de CI

Na segunda execução, a pipeline correu com sucesso. Este processo iterativo ilustra o valor do CI/CD: os erros são detetados e corrigidos de forma sistemática, em vez de ficarem ocultos até ao deploy manual.

== Testes Unitários — Camada DAO

Os testes unitários da camada DAO foram desenvolvidos para validar isoladamente cada objeto de acesso a dados. Cada ficheiro de teste instancia diretamente o DAO correspondente e executa operações CRUD sobre a base de dados de teste.


=== UtilizadorDAO

Este teste valida as operações fundamentais do UtilizadorDAO com instâncias reais das classes de domínio Jogador e Treinador.

Cenários testados: inserção de Jogador e Treinador, recuperação por chave, verificação de pertença, iteração de chaves, e remoção.


=== EventoDAO

O EventoDAO é testado através de um menu interativo que permite criar Treinos e Jogos, listar todos os eventos, e limpar a tabela. O teste valida a persistência polimórfica — o DAO armazena e reconstrói corretamente instâncias de Treino e Jogo a partir da mesma tabela.

=== ComunicadoDAO 

O ComunicadoDAO é testado com operações de inserção, listagem, pesquisa por UUID e limpeza. O teste verifica que o campo corpo é truncado corretamente na apresentação e que o campo data é gerado automaticamente na criação.

== Testes de Integração — Facades de Subsistema

Os testes de integração validam a colaboração entre subsistemas, com particular atenção às dependências de chave estrangeira entre entidades. Cada teste segue um padrão de cinco fases: inicialização, reset, registo de dependências, operação principal, e verificação de persistência.

=== SSGestaoFacade + SSEventosFacade

Este teste valida o fluxo de registo de utilizadores seguido de criação de evento e emissão de convocatória. A fase 4 (ligação FK) é o ponto crítico: falha se os jogadores não foram corretamente persistidos na fase 2.

=== SSLogisticaFacade

Este teste valida o ciclo completo de logística de transporte: registo de viatura, criação de boleia associada a um jogo, e reserva de lugar por um passageiro. Verifica que o sistema de cache em memória da viatura (self.viatura) é corretamente atualizado após o registo.

=== BeiroesLNFacade — Teste Master (auto_test_ln_facade.py)

O teste mais abrangente valida todos os subsistemas através do ponto de entrada único BeiroesLNFacade. Cobre sete fases: reset global, registo de utilizadores, registo de viatura, criação de evento, convocatória, boleia com reserva, e publicação de comunicado. A fase de verificação final confirma que todos os dados persistiram corretamente.

== Testes de Sistema — API REST

Os testes de sistema validam o comportamento do servidor Flask através de chamadas HTTP reais, simulando o que a aplicação Vue.js faria em produção. O teste corre contra o servidor em localhost:8080 e cobre cinco fases.

// Adicionar aqui a tabela

#figure(
  table(
    columns: (auto, 1fr, auto, 1fr),
    stroke: rgb("#CCCCCC"),
    inset: (x: 8pt, y: 6pt),
    align: left,

    thead("Fase", "Endpoint", "Método", "Verificação"),

    ..trow(1,
      [1 — Registo],
      [`/jogadores/jogador`],
      [`POST`],
      [Status 201 Created]
    ),
    ..trow(2,
      [2 — Serialização],
      [`/jogadores/procurar?id=web_j01`],
      [`GET`],
      [Campo `password` ausente na resposta]
    ),
    ..trow(3,
      [3 — Criar Evento],
      [`/eventos`],
      [`POST`],
      [Retorna ID do jogo criado]
    ),
    ..trow(4,
      [3 — Convocatória],
      [`/eventos/jogos/{id}/convocatoria`],
      [`POST`],
      [Status 200 OK]
    ),
    ..trow(5,
      [4 — Resposta],
      [`/eventos/jogos/{id}/resposta`],
      [`POST`],
      [Status 200, presença registada]
    ),
    ..trow(6,
      [5 — Logística],
      [`/boleias`],
      [`POST/GET`],
      [Reserva confirmada]
    ),
  ),
  caption: [Fases do teste de sistema via API REST],
)


Um aspeto relevante verificado na fase 2 é a proteção de dados sensíveis: o campo password nunca é incluído na resposta JSON da API, garantindo que credenciais não são expostas ao cliente. Este comportamento foi explicitamente validado no teste.

== Verificação dos Requisitos Funcionais (Matriz de Rastreabilidade)

A tabela seguinte estabelece a correspondência entre os requisitos funcionais especificados (RF01-RF16) e os testes que os verificam, permitindo confirmar a cobertura funcional do sistema.

//Adicionar aqui tabela

#figure(
  table(
    columns: (auto, 1fr, 1fr, auto),
    stroke: rgb("#CCCCCC"),
    inset: (x: 8pt, y: 6pt),
    align: left,

    thead("Requisito", "Descrição", "Teste(s)", "Coberto"),

    ..trow(1,
      [`RF01`],
      [Registar utilizador (Jogador/Treinador/Presidente)],
      [`test_u_dao`, `auto_test_gestao_facade`],
      [✅]
    ),
    ..trow(2,
      [`RF02`],
      [Autenticar utilizador],
      [`auto_test_web_server` (fase 1+2)],
      [✅]
    ),
    ..trow(3,
      [`RF03`],
      [Gerir perfil de utilizador],
      [`test_u_dao` (get, del)],
      [✅]
    ),
    ..trow(4,
      [`RF04`],
      [Listar utilizadores],
      [`test_u_dao` (iteração)],
      [✅]
    ),
    ..trow(5,
      [`RF05`],
      [Criar Treino],
      [`test_evento_dao` (add_treino)],
      [✅]
    ),
    ..trow(6,
      [`RF06`],
      [Criar Jogo],
      [`test_evento_dao` (add_jogo), `auto_test_gestao_facade`],
      [✅]
    ),
    ..trow(7,
      [`RF07`],
      [Emitir Convocatória],
      [`auto_test_gestao_facade` (fase 4), `auto_test_ln_facade`],
      [✅]
    ),
    ..trow(8,
      [`RF08`],
      [Responder a Convocatória],
      [`auto_test_web_server` (fase 4)],
      [✅]
    ),
    ..trow(9,
      [`RF09`],
      [Registar presenças em Treino],
      [`test_evento_dao`],
      [✅]
    ),
    ..trow(10,
      [`RF10`],
      [Registar resultado de Jogo],
      [`test_evento_dao` (add_jogo)],
      [✅]
    ),
    ..trow(11,
      [`RF11`],
      [Publicar Comunicado],
      [`test_comunicado_dao`, `auto_test_ln_facade` (fase 6)],
      [✅]
    ),
    ..trow(12,
      [`RF12`],
      [Listar Comunicados],
      [`auto_test_web_server` (fase inicial)],
      [✅]
    ),
    ..trow(13,
      [`RF13`],
      [Registar Viatura],
      [`auto_test_boleia_facade` (fase 3)],
      [✅]
    ),
    ..trow(14,
      [`RF14`],
      [Disponibilizar Boleia],
      [`auto_test_boleia_facade` (fase 4)],
      [✅]
    ),
    ..trow(15,
      [`RF15`],
      [Reservar Lugar em Boleia],
      [`auto_test_boleia_facade` (fase 4), `auto_test_ln_facade`],
      [✅]
    ),
    ..trow(16,
      [`RF16`],
      [Cancelar Reserva],
      [`auto_test_boleia_facade`],
      [✅]
    ),
  ),
  caption: [Matriz de rastreabilidade RF vs. testes],
)


Todos os 16 requisitos funcionais se encontram cobertos por pelo menos um teste automatizado. A maior densidade de cobertura recai sobre os subsistemas de Eventos e Logística, que foram alvo de testes de integração dedicados.


== Testes de Aceitação

Os testes de aceitação foram definidos com base nos casos de uso UC1-UC18, seguindo o formato BDD (Behavior-Driven Development): Dado que / Quando / Então. Simulam o comportamento dos dois stakeholders principais do sistema.

=== Cenário — Sr. Quim (Presidente)

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    stroke: rgb("#CCCCCC"),
    inset: (x: 8pt, y: 6pt),
    align: left,

    thead("Cenário", "Dado que", "Quando", "Então"),

    ..trow(1,
      [AC-01: Publicar comunicado],
      [O Presidente está autenticado no sistema],
      [Acede a "Comunicados" e preenche título e corpo],
      [O comunicado aparece na lista para todos os utilizadores]
    ),
    ..trow(2,
      [AC-02: Registar novo jogador],
      [O Presidente tem os dados do novo atleta],
      [Preenche o formulário de registo com tipo "Jogador"],
      [O jogador aparece na lista de plantel com estado ativo]
    ),
    ..trow(3,
      [AC-03: Consultar presenças],
      [Existem treinos registados com presenças],
      [Acede ao detalhe de um treino],
      [Vê a lista de jogadores presentes e ausentes]
    ),
    ..trow(4,
      [AC-04: Ver resultados de jogos],
      [Existem jogos com resultado registado],
      [Acede ao histórico de jogos],
      [Vê golos a favor, golos contra e adversário de cada jogo]
    ),
  ),
  caption: [Testes de aceitação para o Presidente (Sr. Quim)],
)

=== Cenário — Mister Zé (Treinador)
#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    stroke: rgb("#CCCCCC"),
    inset: (x: 8pt, y: 6pt),
    align: left,

    thead("Cenário", "Dado que", "Quando", "Então"),

    ..trow(1,
      [AC-05: Agendar treino],
      [O Treinador está autenticado],
      [Cria novo evento do tipo "Treino" com data, hora e local],
      [O treino aparece no calendário com estado "Agendado"]
    ),
    ..trow(2,
      [AC-06: Emitir convocatória],
      [Existe um jogo agendado e jogadores registados],
      [Seleciona jogadores e emite convocatória para o jogo],
      [Os jogadores convocados podem confirmar ou recusar presença]
    ),
    ..trow(3,
      [AC-07: Registar presença em treino],
      [Um treino decorreu],
      [Marca os jogadores presentes no sistema],
      [As presenças ficam associadas ao treino e consultáveis pelo Presidente]
    ),
    ..trow(4,
      [AC-08: Consultar resposta a convocatória],
      [A convocatória foi emitida],
      [Acede ao detalhe do jogo],
      [Vê quais jogadores confirmaram, recusaram ou não responderam]
    ),
  ),
  caption: [Testes de aceitação para o Treinador (Mister Zé)],
)


=== Avaliação da Qualidade — ISO/IEC 25010

#figure(
  table(
    columns: (1fr, auto, auto, 2fr),
    stroke: rgb("#CCCCCC"),
    inset: (x: 8pt, y: 6pt),
    align: left,

    thead("Característica ISO 25010", "Subcaracterística", "Avaliação", "Justificação"),

    ..trow(1,
      [Usabilidade],
      [Apreensibilidade],
      [*Alta*],
      [Interface Vue.js com formulários simples, validação em tempo real e mensagens de erro em português]
    ),
    ..trow(2,
      [Usabilidade],
      [Operabilidade],
      [*Alta*],
      [Fluxos principais (convocatória, boleia, comunicado) completados em 3 cliques ou menos]
    ),
    ..trow(3,
      [Fiabilidade],
      [Disponibilidade],
      [*Média*],
      [Raspberry Pi com backup híbrido (local + Google Drive) e túnel Cloudflare, mas sem redundância de hardware]
    ),
    ..trow(4,
      [Fiabilidade],
      [Tolerância a falhas],
      [*Média*],
      [Pipeline CI/CD garante que código com testes falhados não é deployado; sem mecanismo de rollback automático]
    ),
    ..trow(5,
      [Manutenibilidade],
      [Modularidade],
      [*Alta*],
      [Arquitetura em 3 camadas com Facade e DAOs; cada subsistema é independente e testável isoladamente]
    ),
    ..trow(6,
      [Manutenibilidade],
      [Testabilidade],
      [*Alta*],
      [Suites de testes automatizados cobrindo todos os RF; pipeline CI/CD executa testes a cada push]
    ),
    ..trow(7,
      [Segurança],
      [Confidencialidade],
      [*Média*],
      [Passwords não expostas na API (verificado em teste); autenticação implementada; sem HTTPS explícito documentado]
    ),
    ..trow(8,
      [Portabilidade],
      [Instalabilidade],
      [*Alta*],
      [Docker e docker-compose garantem ambiente reproduzível; deployment automatizado via `local_deploy.sh`]
    ),
  ),
  caption: [Avaliação de qualidade segundo ISO/IEC 25010],
)

A principal limitação identificada é a ausência de redundância de hardware no servidor (Raspberry Pi), o que reduz a disponibilidade em caso de falha física. Esta limitação é aceite como trade-off consciente face à restrição de custo zero do projeto, e é mitigada pela política de backup híbrido documentada no Capítulo 2.


== Análise Crítica do Processo de Testes

O processo de testes deste projeto apresentou características distintas face ao desenvolvimento tradicional, resultantes do uso de LLM como assistente de desenvolvimento:

*Geração assistida de testes*: Os testes foram gerados com apoio de LLM e depois revistos pela equipa. Este processo foi eficiente mas exigiu validação manual — em alguns casos o LLM gerou testes que assumiam um estado de base de dados que não existia, causando falhas por dependências não satisfeitas.

*Pipeline como safety net*: A falha na primeira execução da pipeline demonstrou o valor do CI/CD: o erro foi detetado automaticamente e corrigido de forma estruturada, em vez de surgir em produção. Este ciclo de feedback é particularmente importante num projeto com um único ambiente de produção (Raspberry Pi).

*Cobertura funcional completa*: Os 16 requisitos funcionais estão todos cobertos por testes automatizados, o que confere confiança no comportamento do sistema face à especificação original.

*Limitação* — ausência de métricas de cobertura de código: Os testes não foram executados com pytest-cov, pelo que não existem métricas formais de cobertura de linha ou de ramo. Esta é uma melhoria identificada para trabalho futuro.

Em suma, o processo de verificação e validação adotado demonstrou que o sistema "O Caderno do Quim" satisfaz os requisitos funcionais especificados, é deployável de forma automatizada e reproduzível, e apresenta características de qualidade adequadas ao contexto e às restrições do projeto.
