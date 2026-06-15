// = Implementação e Desenvolvimento Assistido por LLM

// == Configuração do ambiente de trabalho

// ```
// Considerando tudo o que tens até agora, deves agora proceder à configuração do ambiente de trabalho.
// Entenda-se que se deve configurar um ambiente de desenvolvimento, um ambiente de produção, um ambiente de testes. Com isto tudo, deves, ainda, configurar um modelo de CI/CD.
// Deves seguir quaisquer normas/ISO/RFC que existam, ou boas práticas que sejam adoptadas pela indústria.
// ```

// === Configuração do Ecossistema de Software

// Para configurar o ecossistema de software do Sport Clube "Os Beirões", é necessário desenhar um fluxo que respeite o orçamento zero e a infraestrutura física (Raspberry Pi), garantindo que o sistema seja resiliente e fácil de atualizar.

// A configuração baseia-se nos princípios de *Continuous Integration (CI)* e *Continuous Deployment (CD)* descritos por *Ian Sommerville*, seguindo as normas *ISO/IEC/IEEE 12207* (Processos de Ciclo de Vida de Software).

// === Configuração dos Ambientes

// ==== Ambiente de Desenvolvimento (Local)

// *Propósito:* Codificação e testes unitários rápidos.

// *Configuração:*
// - *Docker Desktop / Docker Compose:* Para replicar o ambiente de produção em qualquer computador da equipa.
// - *Backend:* Instância Flask em modo `DEBUG` com SQLite (para rapidez) ou PostgreSQL em container.
// - *Frontend:* Servidor de desenvolvimento Vue.js com *Hot Module Replacement* (HMR).
// - *Ferramentas:* Git para controlo de versões e `virtualenv` para isolamento de dependências Python.

// ==== Ambiente de Testes / Staging (Simulado)

// *Propósito:* Validar o software antes de ser enviado para o Raspberry Pi na sede do clube.

// *Configuração:*
// - *GitHub Actions Runner:* Utilização de instâncias gratuitas para correr testes automatizados.
// - *Base de Dados:* PostgreSQL temporária (em memória ou container) para garantir compatibilidade com a produção.
// - *Objetivo:* Executar testes de integração e validar as rotas da API REST.

// ==== Ambiente de Produção (Sede d'Os Beirões)

// *Propósito:* Utilização real pelos sócios e atletas.

// *Hardware:* *Raspberry Pi* (OS: Ubuntu Server ou Raspberry Pi OS Lite).

// *Stack:*
// - *Servidor Web:* Gunicorn (WSGI) para servir o Flask.
// - *Database:* PostgreSQL (On-premise).
// - *Segurança:* *Cloudflare Tunnel* (afastando a necessidade de expor o router do clube e providenciando SSL).
// - *Monitorização:* Scripts simples de logs e `UptimeRobot` para alertas de queda de energia.

// === Modelo de CI/CD (Pipeline Automática)

// O fluxo segue o padrão *GitFlow* simplificado, utilizando o *GitHub Actions* devido ao custo zero e integração nativa com o repositório.

// ==== Integração Contínua (CI)

// Sempre que um programador faz `push` para o branch `develop` ou `main`:

// - *Linting & Style:* Verificação de normas PEP8 (Python) e ESLint (Vue.js).
// - *Testes Unitários:* Execução de `pytest` para a lógica de negócio (ex: cálculo de lugares de boleia).
// - *Build:* Compilação do frontend Vue.js para ficheiros estáticos otimizados.

// ==== Entrega / Implementação Contínua (CD)

// Após aprovação nos testes, o deploy para o *Raspberry Pi* é feito via *Cloudflare Tunnel + Webhooks*:

// - *Trigger:* O GitHub Actions sinaliza ao Raspberry Pi (via um agente local ou SSH) que existe uma nova versão estável.
// - *Pull:* O Raspberry Pi executa `git pull origin main`.
// - *Update:*
//   - Reinício suave do Gunicorn (`sudo systemctl restart beiroes-backend`).
//   - Cópia dos ficheiros estáticos do Vue.js para a pasta de serviço do servidor.
// - *Database Migration:* Execução automática de `flask db upgrade` (Alembic) para atualizar o esquema do PostgreSQL sem perda de dados.

// === Política de Backup e Recuperação (Disaster Recovery)

// Conforme a revisão arquitetural, a política de backup é integrada no ambiente de produção:

// - *Periodicidade:* Diária (04h00).
// - *Processo:*
//   - `pg_dump` gera o ficheiro SQL.
//   - Encriptação local do ficheiro.
//   - Upload via `rclone` para uma conta Google Drive/Dropbox gratuita do clube.
// - *Verificação:* Uma vez por mês, a equipa restaura o backup no *Ambiente de Testes* para garantir a integridade dos dados (conforme ISO 27001).

// === Justificação das Decisões

// - *Docker no Desenvolvimento:* Garante o princípio "funciona na minha máquina, funciona no Pi", reduzindo erros de ambiente.
// - *GitHub Actions:* Elimina a necessidade de manter um servidor de CI próprio (como Jenkins), poupando eletricidade e manutenção no Raspberry Pi.
// - *Cloudflare Tunnel:* Decisão crítica para o CD; permite que o GitHub "fale" com o Raspberry Pi dentro da rede do clube de forma segura e sem configurações de IP fixo.

// Este ambiente garante que o Sr. Quim tenha sempre a versão mais estável do software, enquanto a equipa de desenvolvimento pode trabalhar de forma isolada e segura.

// Após uma elaboração da infraestrutura a utilizar, não pretendida pela equipa, esta considerou que
// a sua inclusão no relatório não prejudica, mas reforça a rota e as opções a seguir. Por isso, com
// o objetivo de proceder efetivamente à configuração dos ambientes propusemos o seguinte prompt:

// ```
// ```



// == Implementação incremental do software pretendido
// == Desenvolvimento por módulos
// == Geração de código assistida por LLM
// == Revisão automática e humana
// == Revisão do código gerado (code reviewing)
// == Deteção de smells e sugestão de modificações (refactoring)


= Implementação e Desenvolvimento Assistido por LLM

== Configuração do ambiente de desenvolvimento

Com o intuito de garantir a reprodutibilidade do projeto e o isolamento das dependências tecnológicas, procedeu-se à configuração do ambiente de trabalho. Para este efeito, utilizou-se a tecnologia de contentorização para assegurar que o sistema corre de forma idêntica no computador de desenvolvimento e no Raspberry Pi de destino.

#align(center)[
*Prompt*
]

```
Atuando como um engenheiro de software, deves configurar o ambiente de desenvolvimento para o projeto "O Caderno do Quim". 
Cria um ficheiro docker-compose.yml que inclua um serviço para o backend em Flask (Python 3.11), um serviço para a base de dados PostgreSQL e um volume para persistência. 
Deves também gerar o Dockerfile para o backend, garantindo a instalação das dependências a partir de um requirements.txt. 
Justifica a escolha destas tecnologias com base na restrição de portabilidade e facilidade de deploy num Raspberry Pi.

```

Analisando o output, a equipa verificou que a utilização de Docker permite mitigar o risco de conflitos de bibliotecas no sistema operativo do Raspberry Pi, garantindo que o ambiente de execução é controlado e fácil de restaurar em caso de falha do hardware.

Posteriormente, quando o sistema fora implementado, descobriu-se que, devido à infraestrutura adotada, a configuração da pipeline CI/CD passou a ser feita, não por mecanismos de fluxos complexos do Github, mas por scripts de testes que verificariam a integração e fariam a verificação dos vários tipos de teste, automatizando o processo de deploy, garantindo que o sistema não era quebrado com novas adições. Isto levou a ser necessário um novo ficheiro de configuração para a pipeline, que desempenha-se o processo no próprio servidor onde seria feito o deploy. Com isso, foi utilizado o seguinte prompt.

#align(center)[
  *Prompt*
]

```
Deves refatorar a configuração da pipeline CI/CD de deploy. Este processo deve ser baseado na execução do ficheiro de teste no próprio servidor onde está alojado o código. 
```

#align(center)[
  *Output*
]

Com a alteração do paradigma da pipeline CI/CD — migrando de fluxos complexos e computados na nuvem do GitHub para uma abordagem focada em agentes locais (self-hosted runners) e scripts de automação nativos —, o papel do GitHub Actions passa a ser puramente o de um orquestrador de gatilhos (trigger orchestration).

A verdadeira inteligência do processo (execução dos testes unitários, validação da integração, migrações de dados e hot reload) passa para o servidor físico local (Raspberry Pi). Esta mudança mitiga a latência de rede e reduz a pegada de processamento externo, sendo ideal para a infraestrutura do S.C. "Os Beirões".

Para responder a esta refatoração, são necessários dois ficheiros coordenados: a especificação do fluxo do GitHub e o script bash correspondente que corre localmente no servidor.

```yaml
name: Beiroes CI/CD

on:
  push:
    branches:
      - main
      - dev

jobs:
  deploy:
    runs-on: self-hosted

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Make deploy script executable
        run: chmod +x local_deploy.sh

      - name: Run deployment
        run: ./local_deploy.sh
```

Após testar e verificar que a configuração atende às expectativas, a equipa assumiu esta configuração para a pipeline CI/CD.

== Implementação incremental e modular do Subsistema de Eventos

Prosseguindo para a fase de codificação, adotou-se uma estratégia de desenvolvimento modular, focando inicialmente no *Subsistema de Eventos*. Esta decisão deve-se à criticidade do calendário para resolver a "névoa de incerteza" mencionada pelos stakeholders. 

#align(center)[
*Prompt*
]

```
Baseando-te no diagrama de classes e de sequência do Subsistema de Eventos, gera a implementação em Python (Flask) seguindo o padrão Facade e DAO. 
Deves implementar:
1. A classe de domínio Evento (com subclasses Treino e Jogo).
2. A interface IEventosDAO e a sua implementação EventoDAO para PostgreSQL.
3. A SSEventosFacade que encapsula a lógica de agendamento e validação de conflitos de horário.
O código deve ser limpo e incluir docstrings explicativas.

```

Após a geração, a equipa validou que a lógica de negócio está devidamente isolada da persistência através do DAO, respeitando as decisões arquiteturais de desacoplamento tomadas anteriormente. 

#pagebreak()

== Geração de código assistida e revisão automática

Com o objetivo de garantir a qualidade do código e a ausência de vulnerabilidades, submeteu-se a implementação a um processo de revisão assistida por LLM. Este passo visa detetar problemas que ferramentas de análise estática convencionais poderiam ignorar.

#align(center)[
*Prompt*
]

```
Atua como um revisor de código (code reviewer). Analisa o código do Subsistema de Eventos gerado anteriormente. 
Deves identificar:
- Code Smells (ex: funções demasiado longas ou acoplamento excessivo).
- Possíveis falhas de segurança (ex: SQL Injection na camada DAO).
- Eficiência tática (ex: excesso de acessos ao disco no Raspberry Pi).
Apresenta as sugestões de melhoria num formato de lista e justifica cada alteração com base em Ian Sommerville.

```

#align(center)[
  *Output*
]

Como revisor de código (code reviewer), analisei detalhadamente a implementação do Subsistema de Eventos contida no código fornecido (incluindo app/logic/ss_eventos/ss_eventos_facade.py, app/logic/ss_eventos/evento.py, app/logic/ss_eventos/comunicado.py, app/data/evento_dao.py e app/data/comunicado_dao.py).

Abaixo encontram-se identificados os principais Code Smells, riscos de segurança e ineficiências táticas, acompanhados pelas respetivas propostas de melhoria. Cada ponto é devidamente justificado com base nas diretrizes de Ian Sommerville sobre engenharia de software resiliente, focado em manutenibilidade, fiabilidade e tolerância a falhas de hardware (essencial para o contexto do Raspberry Pi d'Os Beirões).

=== Code Smells (Design & Acoplamento)
*Acoplamento rígido na instanciação interna de entidades (Map para Objetos)*

*Problema:* No método criarEvento(self, dados) do SSEventosFacade, a transformação do dicionário genérico (Map) num objeto concreto (Treino ou Jogo) é feita utilizando condicionais estáticas que instanciam as classes diretamente no fluxo principal do método.

*Sugestão de Melhoria: *Implementar o padrão Factory (Padrão de Criação). O método deve delegar a criação a uma classe especializada (EventoFactory) que processe o dicionário e retorne a instância tipada correta.

*Justificação (Sommerville):* Segundo Sommerville, o princípio do baixo acoplamento (low coupling) dita que as classes devem ser o mais independentes possíveis. Ao externalizar a lógica de instanciação, isola-se o comportamento de criação. Se no futuro o clube introduzir um novo tipo de evento (ex: "AssembleiaGeral" ou "JantarDeAngariação"), altera-se apenas a Fábrica, sem risco de corromper a Fachada estabilizada.

Inconsistência na Interface de Assinatura de Métodos

*Problema:* O método registarPresenca na interface exposta recebe parâmetros primitivos desestruturados (treinoId, jogadorId, presente, nota), enquanto os métodos de criação de eventos recebem estruturas agregadas (dados: dict). Isto quebra a uniformidade da API da camada lógica.

*Sugestão de Melhoria: *Homogeneizar as assinaturas dos métodos, adotando objetos de transferência de dados (DTOs) ou dicionários estruturados uniformes para todas as mutações complexas.

*Justificação (Sommerville):* A manutenibilidade de um sistema depende diretamente da legibilidade e previsibilidade da sua arquitetura. Interfaces uniformes reduzem a carga cognitiva dos programadores que desenvolvem as camadas superiores (Flask/Web), minimizando a introdução de erros acidentais durante integrações rápidas.

\

=== Riscos de Segurança (Camada de Dados & Validação)
*Ausência de Sanitização e Validação de Tipos nas Camadas de Entrada*

*Problema:* O Comunicado e o Evento aceitam strings diretas do dicionário dados enviado pela API sem validação prévia de tamanho ou filtragem de caracteres especiais. Embora os DAOs utilizem mapeamentos que evitam a injeção de SQL direta (caso usem ORM parametrizado por baixo), aceitar dados brutos abre portas a ataques de XSS (Cross-Site Scripting) no armazenamento, contaminando os browsers de outros utilizadores (Vue.js) quando lerem os comunicados na página principal.

*Sugestão de Melhoria:* Introduzir esquemas de validação rígidos (usando bibliotecas leves como pydantic ou validações nativas do Flask/Marshmallow) na fronteira da camada lógica antes de persistir os dados no ComunicadosDAO.

*Justificação (Sommerville):* Sommerville enfatiza que a segurança deve ser desenhada em profundidade (security in depth). Depender unicamente da camada de dados para garantir a integridade do sistema é uma falha de design. A camada de lógica deve rejeitar dados malformados ou excessivamente longos antes de estes tocarem nos DAOs.

=== Falta de Gestão de Concorrência Crítica (Race Conditions)

*Problema:* O método registarPresenca recupera o treino, altera o mapa de presenças interno e volta a guardá-lo. Num ambiente concorrente, se o Mister Zé e o seu adjunto tentarem marcar presenças em simultâneo para jogadores diferentes no mesmo treino, um irá sobrescrever as alterações do outro.

*Sugestão de Melhoria*: Implementar mecanismos de bloqueio otimista (optimistic locking) através de uma versão de controlo ou data de atualização na entidade, ou delegar a mutação atómica diretamente ao banco de dados utilizando queries cirúrgicas de atualização em vez de substituição completa do estado do objeto.

*Justificação (Sommerville):* A fiabilidade (reliability) é um pilar da engenharia de software de sistemas socio-técnicos. Falhas em atualizações simultâneas desgastam a confiança dos utilizadores no ecossistema digital, forçando-os a regressar aos métodos em papel.

=== Eficiência Tática (Otimização para o Raspberry Pi)
Estratégia de Cache Ingénua (Memory Bloat)

*Problema:* O EventoDAO possui um cacheEventos interno que armazena os dados em memória. No entanto, o método put adiciona infinitamente dados ao cache sem qualquer política de desalocação ou invalidação. Com o passar das épocas desportivas, o histórico de treinos e jogos acumulados causará uma degradação severa da memória RAM livre do hardware.

*Sugestão de Melhoria*: Substituir o dicionário global por uma política de cache do tipo LRU (Least Recently Used) com limite máximo de objetos (ex: mantendo apenas os eventos do mês corrente em memória), forçando a leitura física do PostgreSQL apenas para consultas a históricos antigos.

*Justificação (Sommerville):* O design de arquitetura de software deve respeitar as restrições físicas do ambiente operacional. O Raspberry Pi possui recursos de hardware limitados. Gerir a memória de forma sustentável previne que o sistema operativo termine o processo do servidor Flask abruptamente (Out-Of-Memory killer), garantindo a alta disponibilidade exigida para a logística de fim de semana.

Persistência Síncrona Bloqueante com Elevado Desgaste de E/S (Cartão SD)

*Problema:* Cada invocação de put força uma escrita imediata e síncrona no armazenamento físico. Sabendo que o Raspberry Pi corre frequentemente sobre cartões SD (que possuem ciclos limitados de escrita antes de falharem fisicamente), operações em lote — como marcar 20 presenças consecutivas — podem degradar o hardware prematuramente.

*Sugestão de Melhoria*: Agrupar operações repetitivas em transações únicas (Unidade de Trabalho / Unit of Work), garantindo que escritas sequenciais na base de dados sejam consolidadas num único ciclo de E/S físico.

*Justificação (Sommerville):* Sommerville destaca a importância do cálculo do custo de ciclo de vida e resiliência de hardware descentralizado. Reduzir a frequência de operações de escrita em disco estende drasticamente a durabilidade física do servidor local na sede do clube, mitigando despesas imprevistas com a substituição de cartões corrompidos.

A equipa notou que o agente sugeriu a implementação de uma cache em memória no DAO para as consultas frequentes ao calendário, minimizando o desgaste do cartão SD do Raspberry Pi, o que vai ao encontro da política de resiliência definida.

== Refatoração e deteção de smells

Para finalizar o ciclo de desenvolvimento do módulo, procedeu-se à refatoração do código baseando-se nas críticas da fase anterior. O foco incidiu na simplificação das interfaces para garantir que a API Web é atómica e eficiente.

#align(center)[
*Prompt*
]

```
Com base na revisão anterior, procede à refatoração (refactoring) do SSEventosFacade. 
Deves simplificar o método de validação de conflitos de horário utilizando as sugestões de otimização de memória. 
Garante que a API Web (Flask) consome esta fachada de forma transparente e que os erros de negócio (ex: data no passado) são devolvidos com os códigos HTTP adequados.

```

Analisando a versão final, concluiu-se que o código refatorado apresenta uma maior manutenibilidade e robustez operacional (objetivo do prom) , estando pronto para a integração com o Front-end em Vue.js.

