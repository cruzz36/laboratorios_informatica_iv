= Arquitetura e Design do Software utilizando LLM

== Definição da arquitetura global do sistema

Com o intuito de obter do agente uma definição da arquitetura global do sistema, propusemos o
seguinte prompt:

#align(center)[
  *Prompt*
]

```
Agora numa fase de modelação do software, deves agora desenvolver uma definição da arquitetura global do sistema, justificando devidamente cada decisão. Deves basear-te no Software Engineering, Ian Sommerville.
Restrições: deves seguir o contexto até agora desenvolvido.
```

O output que o agente apresentou ficou aquém do esperado, apesar de devidamente justificado, mas, após uma pesquisa, determinou-se a ISO a seguir neste caso, e conclui-se que a proposta não seguiu o ISO 42010, norma do *_IEEE_* para descrição de arquiteturas de sistemas de software.

Portanto propusemo o seguinte prompt:

```
Refaz a definição da arquitetura global do sistema, com base no RFC 42010, justificando devidamente cada decisão com base no contexto definido anteriormente.
Deves considerar que pretendemos utilizar a linguagem Python com a framework Flask para um desenvolvimento mais célere.
Deve ser uma aplicação web, para que seja possível executar a aplicação independentemente do dispositivo.
Para o front-end, pretendíamos utilizar Vue.js, dada a familiaridade da equipa de desenvolvimento com a framework, e o CSR ser apropriado para o contexto desta aplicação.
A aplicação deve ser assentada numa 3-layered architecture, para que possa existir um desenvolvimento das camadas independentes umas das outra, e possa permitir adaptar as camadas consoante os requisitos do sistema mais facilmente. 
Para o backend, pretendemos utilizar um raspberry pi, que deverá possuir uma base de dados PostgreSQL com um tunnel cloudflare, utilizando gunicorn para deploy do servidor flask.
```

#align(center)[
  *Output*
]

Esta definição de arquitetura para "O Caderno do Quim" segue as diretrizes da norma *ISO/IEC/IEEE 42010:2011*, focando-se na descrição de uma estrutura que responda às preocupações dos _stakeholders_ e respeite as restrições de infraestrutura física e lógica solicitadas.

De acordo com *Ian Sommerville*, a arquitetura de um sistema é o esqueleto que permite gerir a complexidade e garantir que requisitos não funcionais, como a manutenibilidade e a portabilidade, sejam atingidos.



=== Identificação da Arquitetura (ISO 42010)

- *Sistema:* Plataforma de Gestão Integrada S.C. "Os Beirões".
- *Stakeholders:* Sr. Quim (Presidente), Mister Zé (Treinador), Jogadores, Equipa de Desenvolvimento.
- *Preocupações:* Custo zero de manutenção (infraestrutura caseira), facilidade de acesso via browser e desenvolvimento modular para rápida adaptação.



=== Estilo Arquitetural: 3-Layered Architecture (Três Camadas)

Seguindo o requisito de desenvolvimento independente e adaptabilidade, o sistema é estruturado em três camadas lógicas distintas. Esta separação permite que a equipa de front-end e back-end trabalhe em paralelo sem bloqueios.

==== Camada de Apresentação (Presentation Layer - Vue.js)

- *Tecnologia:* *Vue.js* com *Client-Side Rendering (CSR)*.
- *Decisão:* A interface corre no browser do utilizador.
- *Justificação:* O CSR é ideal para o contexto d'Os Beirões, pois, após o carregamento inicial, a navegação entre ecrãs (ex: passar da Convocatória para a Reserva de Boleia) é instantânea. Dada a familiaridade da equipa com Vue.js, garantimos uma UI reativa e intuitiva para utilizadores com baixa literacia digital.

==== Camada de Lógica de Negócio (Business Logic Layer - Flask)

- *Tecnologia:* *Python* com a framework *Flask*.
- *Decisão:* Implementação de uma API RESTful.
- *Justificação:* Flask, sendo um _micro-framework_, permite um desenvolvimento célere e leve, essencial para correr num *Raspberry Pi*. Esta camada processa as regras de negócio (ex: validar se ainda é permitido cancelar uma boleia ou se o utilizador tem permissões de Presidente).

==== Camada de Dados (Data Layer - PostgreSQL)

- *Tecnologia:* *PostgreSQL* com *SQLAlchemy (ORM)*.
- *Decisão:* Base de dados relacional robusta.
- *Justificação:* O PostgreSQL garante a integridade dos dados (essencial para não perder registos de presenças ou exames médicos). O SQLAlchemy atua como ponte, permitindo que a lógica de negócio manipule dados como objetos Python, facilitando a manutenção.



=== Vista de Infraestrutura e Implementação (Physical View)

Esta secção descreve como o software será alojado de forma a respeitar o orçamento inexistente do clube, utilizando hardware de baixo consumo e custo.

- *Servidor Local (On-premise):* Utilização de um *Raspberry Pi*.  
  - _Justificação:_ Baixo consumo energético e custo único de aquisição, eliminando mensalidades de servidores Cloud (AWS/Azure).

- *Servidor de Aplicação:* *Gunicorn (WSGI)*.  
  - _Justificação:_ O servidor de desenvolvimento do Flask não é seguro nem performante. O Gunicorn oferece a robustez necessária para lidar com múltiplos acessos simultâneos (ex: domingo de manhã quando todos verificam as boleias).

- *Exposição e Conetividade:* *Cloudflare Tunnel*.  
  - _Justificação:_ Resolve o problema dos ISPs domésticos (IP dinâmico e CGNAT). Permite expor o Raspberry Pi à Web de forma segura sem abrir portas no router da sede ou da casa do Sr. Quim, garantindo que a *Web App* seja acessível em qualquer lugar via HTTPS.


=== Justificação das Decisões de Design (Contexto vs. Tecnologia)

#table(
  columns: 3,
  [*Decisão*], [*Motivação (Contexto)*], [*Justificação Técnica*],

  [*Aplicação Web*], 
  [Diversidade de dispositivos dos jogadores.], 
  [Independência de SO (Android/iOS/PC) e zero instalação.],

  [*Flask + Python*], 
  [Necessidade de entrega rápida e código simples.], 
  [Celeridade no desenvolvimento e facilidade de manutenção.],

  [*Raspberry Pi*], 
  [Orçamento zero para mensalidades Cloud.], 
  [Solução _self-hosted_ durável e de baixo custo operacional.],

  [*3-Layered*], 
  [Desenvolvimento independente e ágil.], 
  [Desacoplamento total; facilita a troca da DB ou da UI no futuro.],

  [*Cloudflare Tunnel*], 
  [Falta de IP fixo ou conhecimentos de rede.], 
  [Segurança e acessibilidade externa simplificada.]
)

=== Considerações de Sommerville (Segurança e Disponibilidade)

De acordo com Sommerville, em sistemas baseados em hardware simples (como o Raspberry Pi), a *Fiabilidade* é crítica.

- *Backup:* O PostgreSQL deve ser configurado para backups periódicos para um armazenamento externo (ex: Pen Drive ou Dropbox gratuito), protegendo "O Caderno do Quim" de falhas no cartão SD do Raspberry Pi.

- *Sessões:* Utilização de *JWT (JSON Web Tokens)* para autenticação, permitindo que os jogadores permaneçam logados no telemóvel sem sobrecarregar a memória do servidor local.

Após uma verificação e validação com a equipa, entendemos que este seja uma justificação das
decisões adequadas e uma infraestrutura que se adequa ao contexto elaborado.

// === Arquitetura com Flask segundo ISO/IEC/IEEE 42010

// Esta definição da arquitetura global para o sistema *"O Caderno do Quim"* segue rigorosamente a norma *ISO/IEC/IEEE 42010:2011*, integrando as orientações de *Ian Sommerville* para sistemas baseados na Web. 

// A escolha de *Python com Flask* é estratégica: permite um desenvolvimento *agile* (célere), código legível e uma pegada de memória reduzida, ideal para servidores de baixo custo.

// ==== Identificação da Descrição de Arquitetura (AD)

// + *Sistema:* Sistema de Gestão do Sport Clube *"Os Beirões"*.
// + *Interessados (Stakeholders):* Sr. Quim (Presidente), Mister Zé (Treinador), Atletas, Equipa de Desenvolvimento.
// + *Preocupações (Concerns):* Simplicidade de uso, custo zero de manutenção, portabilidade total e rapidez de resposta em redes móveis instáveis.

// ==== Pontos de Vista Arquiteturais (Architecture Viewpoints)

// Segundo a *42010*, os pontos de vista definem as convenções para construir as vistas. Para este contexto, focamos em três:

// ===== Ponto de Vista Funcional (Lógica de Aplicação)

// Foca-se na organização das funcionalidades do sistema em componentes Flask.

// + *Modelo:* Padrão *MVC (Model-View-Controller)* simplificado.
//   - *Model:* Classes Python com *SQLAlchemy* (ORM).
//   - *View:* Templates *Jinja2* (HTML5/CSS3) para renderização no servidor, garantindo leveza no cliente.
//   - *Controller:* Rotas Flask que gerem a lógica de negócio (ex: validar se há vagas na boleia).

// ===== Ponto de Vista de Informação (Dados)

// Foca-se na persistência e integridade dos dados do clube.

// + *Modelo:* Relacional. Utilização de *SQLite* (para desenvolvimento/testes) e *PostgreSQL* (em produção via Free Tier), garantindo que a "verdade" do clube não se perca em pens perdidas.

// ===== Ponto de Vista de Distribuição (Infraestrutura)

// Foca-se em como o software é entregue aos utilizadores na Beira Interior.

// + *Modelo:* Cliente-Servidor (Web).
//   - *Servidor:* Alojamento em Cloud (ex: *Render* ou *PythonAnywhere*), aproveitando os escalões gratuitos para Python.
//   - *Cliente:* Qualquer browser moderno (Smartphone, Tablet ou PC).

// ==== Vistas da Arquitetura (Architecture Views)

// ===== Vista Lógica e de Processo

// O sistema será estruturado em *Blueprints* do Flask para garantir a separação de interesses (SoC):

// + `auth`: Gestão de sessões e logins.
// + `plantel`: CRUD de jogadores e contactos de emergência.
// + `desporto`: Gestão de treinos, convocatórias e resultados.
// + `logistica`: Sistema de gestão de boleias e viaturas.

// ===== Vista de Implementação

// #table(
//   columns: 3,
//   [*Componente*], [*Tecnologia*], [*Justificação (Contexto/Sommerville)*],

//   [Backend], [Python 3.x + Flask], [Desenvolvimento célere e manutenção simples por terceiros.],
//   [Frontend], [Jinja2 + Bootstrap 5], [Interface responsiva e leve; botões grandes para baixa literacia.],
//   [Base de Dados], [SQLAlchemy + Postgres], [Garante a integridade dos dados (ACID) a custo zero.],
//   [Segurança], [Flask-Login + Werkzeug], [Proteção de dados sensíveis sem complexidade excessiva.],
// )

// ==== Decisões Arquiteturais e Justificação (Rationale)

// #quote[
// "A arquitetura de um sistema reflete as prioridades dos seus interessados." — *Ian Sommerville*
// ]

// + *Server-Side Rendering (SSR) vs SPA:*
//   - Optou-se por renderização no servidor (Flask/Jinja2) em vez de frameworks complexos como React.
//   - *Justificação:* Reduz o processamento no telemóvel do utilizador (muitas vezes aparelhos antigos) e melhora a performance em redes 3G da Beira, pois o browser apenas recebe HTML pronto.

// + *Escolha do Flask:*
//   - Ao contrário do Django (mais pesado), o Flask é "micro".
//   - *Justificação:* Permite construir apenas o que o Sr. Quim precisa, evitando funcionalidades desnecessárias que confundiriam a navegação e pesariam no carregamento.

// + *Acessibilidade Universal (Web):*
//   - *Justificação:* Ao ser uma aplicação Web, eliminamos a barreira da instalação. Basta um link no WhatsApp para o Sr. Quim entrar no "caderno digital", independentemente de usar Android, iOS ou o PC da sede.

// ==== Consistência e Conformidade

// Esta arquitetura resolve o conflito entre o "romantismo d'antigamente" e a necessidade de organização moderna. Ao utilizar tecnologias *Open Source* e robustas (Python/Flask), garantimos que o sistema é:

// + *Verificável:* Cada rota corresponde a um Caso de Uso.
// + *Económico:* Zero licenciamento.
// + *Resiliente:* Centralização total da informação conforme exigido.

// Segundo output

// === Definição Arquitetural segundo ISO/IEC/IEEE 42010

// Com base na norma *ISO/IEC/IEEE 42010:2011*, a arquitetura de um sistema é definida pelos seus conceitos fundamentais, propriedades e as relações entre os seus elementos e o ambiente. Para o sistema *"O Caderno do Quim"*, a arquitetura foi desenhada para resolver o "caos logístico" e a "dispersão de informação" descritos no contexto, respeitando as restrições de custo zero e baixa literacia.

// ==== Identificação de Stakeholders e Preocupações (Concerns)

// Segundo a norma, a arquitetura deve responder às necessidades dos interessados. No SC *"Os Beirões"*, identificamos:

// + *Sr. Joaquim "Quim" Barrela (Presidente):* Preocupado com a centralização da informação legal e a sobrevivência do clube sem custos.
// + *Mister Zé (Treinador):* Preocupado com a disponibilidade dos dados para planeamento tático e registo de presenças.
// + *Jogadores e Proprietários:* Preocupados com a mobilidade e a coordenação em tempo real das boleias.
// + *Equipa de Desenvolvimento:* Preocupada com a manutenibilidade e o orçamento zero.

// ==== Pontos de Vista Arquiteturais (Architecture Viewpoints)

// Para endereçar estas preocupações, a arquitetura é descrita através de três vistas fundamentais, baseadas nas recomendações de *Ian Sommerville* para sistemas de informação distribuídos.

// ===== Vista Funcional (Functional View)

// Aplica o modelo de *Arquitetura em Camadas (Layered Architecture)* para garantir a separação de responsabilidades e a evolução independente do sistema.

// + *Camada de Apresentação (User Interface):* Implementada como uma *PWA (Progressive Web App)*. Permite uma interface "limpa", baseada no sistema de semáforo (cores vs. texto denso), facilitando a utilização por pessoas com baixa literacia digital.
// + *Camada de Processamento (Business Logic):* Gere as regras de negócio atómicas (ex: validação de vagas na boleia, verificação de idades, controlo de permissões do Presidente vs. Treinador).
// + *Camada de Dados (Data Management):* Repositório centralizado que elimina os dossiers poeirentos e ficheiros Excel dispersos.

// ===== Vista de Implementação e Distribuição (Deployment View)

// Utiliza o modelo *Cliente-Servidor (SaaS)* com uma abordagem *Serverless (BaaS)*.

// + *Cliente (Thin Client):* O telemóvel do utilizador executa apenas o código de interface. Por ser PWA, funciona sem instalação via App Store, reduzindo a fricção e o custo.
// + *Servidor (Cloud Services):* Toda a lógica e armazenamento residem em serviços de "Free Tier" (como Firebase ou Supabase).
// + *Comunicação:* Protocolo *HTTPS* (segurança) com sincronização em tempo real via WebSockets, crucial para que o estado das boleias seja fidedigno no momento da partida na praça da vila.

// ===== Vista de Dados (Data View)

// Focada na *Consistência e Integridade*.

// + *Repositório Único:* Os dados deixam de ser "voláteis" (memória do Mister Zé) para serem persistentes.
// + *Relacionamentos:* A arquitetura de dados reflete o modelo de domínio (Viatura -> Lugar -> Jogador), garantindo que a remoção de um evento (cancelamento por chuva) propague notificações para todos os afetados.

// ==== Decisões Arquiteturais e Justificação (Rationale)

// Conforme a *ISO 42010*, as decisões devem ser justificadas perante os riscos e restrições:

// + *Adoção de PWA vs. App Nativa:*
//   - *Justificação:* Elimina o custo de 99\$/ano da Apple e as atualizações manuais. Sommerville destaca a PWA pela sua capacidade de cache offline, vital para consultar contactos de emergência em zonas da Beira com sinal fraco.

// + *Arquitetura Serverless:*
//   - *Justificação:* Resolve a restrição de "orçamento inexistente". O sistema escala a custo zero para o volume de um clube local e desonera o Sr. Quim de preocupações com manutenção de servidores.

// + *Segurança Baseada em Perfis (RBAC):*
//   - *Justificação:* Garante que a "secretaria" (Sr. Quim) mantém o controlo legal, enquanto o Treinador foca no desportivo, protegendo dados sensíveis de atletas (RGPD).

// ==== Consistência Arquitetural

// A arquitetura global assegura que o sistema não seja apenas uma ferramenta técnica, mas o *"novo caderno do Quim"*. A simplicidade da camada de apresentação (camuflando a complexidade do backend em tempo real) garante que a "mística" do clube se mantenha, enquanto a tecnologia resolve o caos logístico por trás das cenas.

// Primeiro output

// === Arquitetura do Sistema "O Caderno do Quim"

// Para a definição da arquitetura global do sistema *"O Caderno do Quim"*, baseio-me nos princípios de *Ian Sommerville* (Arquitetura de Software como a espinha dorsal de sistemas socio-técnicos) e na norma *ISO/IEC/IEEE 42010:2011*, que estabelece os requisitos para descrições de arquitetura de sistemas.

// A arquitetura foi desenhada para ser *robusta no conteúdo, mas invisível na forma*, respeitando as restrições de literacia digital e orçamento zero.

// ==== Estilo Arquitetural: Arquitetura em Camadas (Layered Architecture)

// Seguindo a recomendação de Sommerville para sistemas de gestão de informação, adotamos uma estrutura de *quatro camadas*. Esta separação permite que alterações na interface (UX) não afetem a lógica de negócio (ex: regras de convocatória).

// + *Camada de Apresentação (Interface):* Web App Responsiva (PWA). Focada em botões grandes e feedback visual imediato.
// + *Camada de Aplicação (Serviços):* Gere fluxos como "Reservar Boleia" ou "Efetuar Convocatória", coordenando a interação entre utilizadores.
// + *Camada de Lógica de Domínio (Business Logic):* Implementa as regras do clube (ex: limite de tempo para cancelar boleias, restrição de acesso do Presidente).
// + *Camada de Dados:* Repositório centralizado onde reside a "verdade" do clube.

// *Justificação:* Facilita a manutenção. Se o clube crescer e precisar de uma app nativa, a lógica de negócio e os dados permanecem intactos.

// ==== Modelo de Distribuição: Cliente-Servidor (Cloud-Based SaaS)

// O sistema seguirá um modelo *Thin-Client*, onde o processamento pesado e o armazenamento ocorrem na nuvem, e o telemóvel do utilizador serve apenas para visualização.

// + *Tecnologia Proposta:* *PWA (Progressive Web App)*.
// + *Justificação:*
//   - *Custo Zero:* Evita as taxas anuais de publicação na Apple App Store (99\$/ano) ou Google Play.
//   - *Atualizações:* O Sr. Quim e o Mister Zé terão sempre a última versão sem precisarem de ir à "loja de apps" atualizar.
//   - *Resiliência (Offline-first):* Em zonas da Beira com fraca cobertura, o PWA permite consultar o calendário ou o contacto de emergência mesmo sem internet (cache local), sincronizando os dados assim que recuperar rede.

// ==== Arquitetura de Dados: Repositório Centralizado (BaaS - Backend as a Service)

// Para cumprir a restrição de *orçamento inexistente*, a infraestrutura será baseada em serviços *Serverless* (como Firebase ou Supabase).

// + *Justificação:*
//   - Estes serviços oferecem um "Free Tier" generoso que suporta perfeitamente o volume de dados de um clube de vila (centenas de jogadores, não milhões).
//   - *Tempo Real:* Essencial para o requisito *RNF05 (Integridade Logística)*. Quando um jogador reserva o último lugar num carro, a atualização deve ser instantânea para todos os outros, evitando sobrelotação.

// ==== Decisões Arquiteturais e Mapeamento de Restrições

// #table(
//   columns: 3,
//   [*Decisão Arquitetural*], [*Norma/Referência*], [*Justificação baseada no Contexto*],

//   [PWA (Mobile-First)], [Sommerville (Mobile Systems)], [Acesso no campo, na praça da vila e em deslocações. Baixa barreira de entrada técnica.],
//   [Autenticação Descentralizada], [RFC 7519 (JWT)], [Utilização de tokens simples para que o utilizador não tenha de fazer login repetidamente (conveniência para baixa literacia).],
//   [Segurança por Funções (RBAC)], [ISO 42010 (Security View)], [Garante que apenas o Sr. Quim vê dados sensíveis, protegendo o clube de fugas de informação acidentais.],
//   [API RESTful], [Sommerville (Client-Server)], [Garante que o sistema seja leve e rápido em redes 3G (Beira Interior).],
// )

// ==== Visão de Segurança e Privacidade (ISO 42010)

// Considerando que o sistema lida com dados pessoais e contactos de emergência, a arquitetura prevê:

// + *Encriptação em Trânsito (SSL/TLS):* Obrigatório, mesmo sendo uma solução gratuita.
// + *Isolamento de Dados:* Os jogadores apenas conseguem ler dados públicos (quem joga, quem leva carro), enquanto a escrita em perfis de terceiros é exclusiva do Presidente.

// ==== Conclusão da Arquitetura

// Esta arquitetura *minimiza o risco operacional*. Ao delegar a gestão de servidores para fornecedores de nuvem (Serverless) e focar na simplicidade do cliente (PWA), a equipa de desenvolvimento garante que o sistema "sobreviva" ao fim do projeto, sem custos para o Sr. Quim e sem necessidade de suporte técnico constante.

== Revisão arquitetural

Apesar de haver concordância com as decisões, entendemos que deve ser feita uma revisão para 
complemento e verificação das decisões tomadas, nomeadamente em relação às políticas de backup
dos dados. Isto levou-nos a elaborara o seguinte prompt, seguindo uma abordagem de pedido, seguido
de restrições, o que notamos que o agente responde melhor.

#align(center)[
  *Prompt*
]

```
Deves executar uma revisão arquitetural antes de avançar, questionando todas as decisões, justificando devidamente o que for ambíguo. 
Deves especificar a política e esquema processo de backup da base de dados. Para tal, deves considerar o volume de dados, periodicidade, e criticidade, e local. 
```

#align(center)[
  *Output*
]

Esta revisão arquitetural segue os princípios de *Ian Sommerville* sobre a análise de riscos em sistemas críticos e a norma *ISO/IEC/IEEE 42010*, focando na robustez da solução face às limitações do hardware e do contexto social d'Os Beirões.

=== Revisão Arquitetural: Questionamento e Justificação

Antes de avançarmos para a implementação, é vital colocar a arquitetura "sob stress" para garantir que o sistema não falha quando o Mister Zé mais precisar dele.

==== O Raspberry Pi como Servidor de Produção

- *A Questão:* Um Raspberry Pi utiliza cartões SD que são propensos a corrupção de dados após muitos ciclos de escrita. É seguro confiar nisto para contactos de emergência?
- *Justificação:* A decisão mantém-se pelo *custo zero*, mas com uma mitigação: o sistema deve minimizar escritas em disco (logs em memória) e utilizar uma política de backup agressiva. O PostgreSQL é superior ao SQLite aqui porque lida melhor com quebras de energia súbitas (comum em zonas rurais) através do seu mecanismo de _Write-Ahead Logging_ (WAL).

==== Cloudflare Tunnel vs. Port Forwarding

- *A Questão:* Porquê introduzir a dependência de um serviço externo (Cloudflare) em vez de abrir portas no router?
- *Justificação:* Segurança e *Literacia Técnica*. Abrir portas expõe o IP da sede a ataques. O túnel permite que o sistema funcione atrás de CGNAT (comum em ISPs de vilas) sem que o Sr. Quim tenha de configurar regras de firewall complexas. Garante também o HTTPS gratuito, essencial para a confiança dos atletas.

==== Vue.js (CSR) em dispositivos antigos

- *A Questão:* O Client-Side Rendering (CSR) exige mais processamento do telemóvel. Os telemóveis antigos da vila vão aguentar?
- *Justificação:* Sim. A aplicação é funcionalmente simples. O benefício da reatividade do Vue.js (não precisar de recarregar a página para ver se uma vaga de boleia foi preenchida) supera o custo de processamento inicial. O uso de *Gunicorn* no backend libertará o Raspberry Pi para servir apenas os dados (JSON), tornando a resposta célere.

=== Política e Processo de Backup da Base de Dados

O "Caderno do Quim" digital não pode desaparecer se o Raspberry Pi avariar. Abaixo defino a política de salvaguarda.

==== Análise de Requisitos de Backup

#table(
  columns: 3,
  [*Parâmetro*], [*Especificação*], [*Justificação*],

  [*Volume de Dados*],
  [Muito Baixo (< 50MB/ano)],
  [O clube tem poucas dezenas de atletas e registos de texto.],

  [*Periodicidade*],
  [Diária (Automática)],
  [O ritmo de alteração é baixo durante a semana, mas crítico no fim de semana.],

  [*Criticidade*],
  [*Muito Alta*],
  [A perda de dados significa a paragem total da logística do clube.],

  [*Local de Destino*],
  [Híbrido (Local + Nuvem)],
  [Proteção contra falha do hardware e perda de conetividade.]
)

==== Esquema do Processo de Backup

O processo será automatizado através de um _cron job_ no sistema operativo (Linux) do Raspberry Pi:

+ *Backup Local (Snapshot):*
   - Todos os dias às 03:00 AM, o sistema executa um `pg_dump` da base de dados PostgreSQL.
   - O ficheiro é comprimido (`.tar.gz`) e guardado numa partição separada do cartão SD ou, idealmente, numa Pen Drive USB ligada ao Pi (para evitar o desgaste do SD).

+ *Backup Remoto (Off-site):*
   - Após o dump local, o sistema utiliza o *Rclone* ou um script Python para enviar o ficheiro para um serviço de armazenamento gratuito (ex: Google Drive associado ao email do clube ou Dropbox).
   - *Justificação:* Garante que, se o Raspberry Pi "arder" ou for roubado da sede, o Sr. Quim pode recuperar tudo num novo dispositivo em minutos.

+ *Política de Retenção:*
   - *Diários:* Manter os últimos 7 dias.
   - *Mensais:* Manter o último backup de cada mês durante a época desportiva.
   - *Justificação:* Permite recuperar dados apagados acidentalmente pelo Mister Zé sem ocupar espaço excessivo no armazenamento gratuito.

==== Recuperação (Disaster Recovery)

Em caso de falha total do cartão SD:

+ Substituir o cartão SD com uma imagem base (OS + Flask + Postgres).
+ Restaurar o último backup remoto via comando `pg_restore`.
+ O tempo estimado de recuperação (RTO) deve ser inferior a 2 horas.

=== Conclusão da Revisão

A arquitetura é *coesa*. O risco do hardware (Raspberry Pi) é mitigado pela robustez do PostgreSQL e pela política de backup externa. O uso de *Gunicorn* como servidor WSGI garante que a aplicação Flask não "congele" quando vários jogadores acederem ao mesmo tempo antes de um jogo.

Acreditamos que a revisão estrutural está realizada, dado que foram justificadas algumas 
ambiguidades deixadas pela arquitetura anterior, nomeadamente em relação às políticas de backup
aplicadas à base de dados.

== Diagramas de classes

Com o intuito de desenvolver diagramas de classes para suportar ou representar a arquitetura do
sistema, e dado que pretendemos adotar o método proposto pelo Sr. Professor António Nestor Ribeiro.
Isto porque o método, por adotar o padrão arquitetural Facade e utilizar interfaces, permite um 
desacoplamento da lógica de negócio da camada de apresentação, acordando na API o comportamento exposto. Esta lógica permite o design do sistema seguindo um método conhecido pela equipa de
desenvolvimento e ainda uma tradução para um sistema Web não alterando o que está descrito nos 
diagramas. Por estas razões, propusemos o seguinte prompt:

#align(center)[
  *Prompt*
]

```
Deves agora proceder ao diagrama de classes correspondente às decisões tomadas até ao momento. Deves apresentar o plano em texto para plantUML.

- Deves criar subsistemas, que representem os módulos do sistema.

- Cada subsistema deve possuir um Facade, de forma a que seja possível mapear facilmente a API a ser disponibilizada via Web.

- Deve por fim existir um Facade geral que seja uma junção de todos os Facades dos subsistemas.
```

Analisando o output, percebemos que o agente, implementou apenas um diagrama de package, onde 
refere apenas esboços dos diagramas pertendidos. A equipa não aprovou o output, pelo que propusemos
o seguinte prompt:

#align(center)[
  *Prompt*
]

```
A solução apresenta um diagrama de package, com apenas um esboço das API, Facade e classes de cada subsistema. Deves implementar todas as classes necessárias para cada subsistema, sendo possível utilizar uma parte das classes propostas na solução anterior
```

A solução proposta a este prompt demonstrou que ainda existia falta de informação e incoerência de
atributos, métodos e relações de classes com descrição, algo que não pretendemos, tendo a equipa
acabado por recusar a solução do agente. Entendemos que o pedido da arquitetura no seu todo é 
uma tarefa para a qual o agente sacrifica informação, pelo que iremos propor prompts para cada subsistema.

#align(center)[
  *Prompt*
]
```
Incompleto. Deves ignorar a tua solução e recomeçar. Para simplificar, deves primeiro propor um diagrama de classes para o subsistema de utilizadores, onde deves propor uma interface de um Facade, e o próprio facade que implement os métodos:

- Autenticar

- Editar utilizador

- Registar Jogador

- Inativar Jogador

- Procurar Jogador

Deves explicitar as classes com os todos seus atributos e métodos. Para relações, não apresentes descrição, apenas multiplicidade e qualificadores, caso se trate de uma relação com comportamento semelhante a um Map ou Dicionário.
```

#figure(
  image("../images/SSgestao.png",width: 90%),
  caption: [Diagrama de classes para o subsistema de utilizadores]
)

Analisando o output entendemos que o diagrama integra as entidades pertencentes ao problema,
apresentando uma solução estrutural para o subsistema. Utiliza um método de abstração de DAO
para uma implementação mais célere, dado que ao implementar a API de dicionários ou Mapas,
permite desenvolver a lógica de negócio de forma independente da camada de persistência.

#figure(
  image("../images/abstractDAO_v2.png"),
  caption: [Diagrama de classes para abstração de classes DAO de objetos]
)

#align(center)[
  *Prompt*
]

```
Deves agora implementar, de forma semelhante, o subsistema de Eventos ou Calendario.
Considera que deves possuir o mínimo de DAO possível, e um DAO não necessariamente acede a apenas uma tabela.
```

#figure(
  image("../images/SSEventos.png"),
  caption: [Diagrama de classes para subsistema de eventos]
)

#align(center)[
  *Prompt*
]
```
Deves agora implementar o subsistema de boleias ou car pooling, seguindo a mesma forma. Deve exitir um BoleiaDAO, que encapsule o acesso à base de dados e que implemente métodos para tratar boleias e viaturas. Como o volume das viaturas não deverá exceder as 25 viaturas, deve existir um Map ou dicionário das viaturas que é carregado para memória quando é iniciado o BoleiaDAO.
```
#figure(
  image("../images/SSLogistica.png"),
)

```
Deves agora implementar o subsistema de operações desportivas. Deves seguir a mesma forma ou padrão arquitetural, considerando que pode ser possível apenas carregar para memória informações que não sejam alteradas muitas vezes e que tenham um volume de dados baixo. Deves utilizar relações de agregação em detrimento de utilizar apenas os ids.
```

Analisando o diagrama de output, o diagrama apresenta um Facade de Operações, algo que não será 
correto segundo o nosso método, porque o DAO deve estar associado a uma classe do sistema que seja
mantida em persistência. Dado que não existe uma classe Operação, a equipa entendeu que não devemos aceitar a solução proposta, pelo que propusemos o seguinte prompt

#align(center)[
  *Prompt*
]

```

```

#figure(
  image("../images/api_geral.png"),
)

== Diagramas de sequência e componentes necessários
== Design de interfaces
== Documentação
== Diagramas UML produzidos
== Especificação de API e as decisões arquiteturais tomadas