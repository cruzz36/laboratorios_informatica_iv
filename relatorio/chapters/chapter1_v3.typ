= Conceção e Engenharia de Requisitos Assistida por LLM


== Análise de contexto e restrições

É necessária a geração de um contexto e de restrições para um  o assistente de código gerou o output seguinte para o respetivo prompt:

#align(center)[
*Prompt*:
]

"Fazes parte de uma equipa de desenvolvimento de sistemas de software, que pretende desenvolver um sistema de software para um clube de futebol português, pequeno e provinciano, com problemas simples que precisam de ser resolvidos pelo sistema. 
Este clube tem os problemas seguintes:

*Problema*\
Num clube pequeno, a informação dos jogadores costuma estar:

em folhas de papel
em Excel disperso
ou apenas na cabeça do treinador
Isso causa problemas como:

dificuldade em saber quem está inscrito
dados desatualizados (contactos, idade, posição)

*Problema*\
Nos clubes pequenos:

datas de jogos ficam em papéis ou mensagens
jogadores esquecem-se
difícil ver próximos jogos


dificuldade em saber quem pode jogar num jogo

*Problema*\
Normalmente:

convocatórias são feitas no WhatsApp
o treinador não sabe quem vai aparecer
presença em treinos não fica registada

*Problema*\
A comunicação é muitas vezes:

dispersa por vários grupos de WhatsApp
jogadores não recebem informações importantes
mudanças de horário perdem-se

*Problema*\
Nos clubes pequenos, os jogos fora implicam:

jogadores a ir em carros de pais ou dirigentes
dificuldade em saber quem tem transporte
jogadores que ficam sem boleia
Tudo é combinado em mensagens ou à última hora.

Gera o contexto para este clube, criando um nome, um dono que seja um apaixonado do futebol, e uma breve história do clube, onde a história não mais de 10 linhas. 
No contexto, devem estar presentes a descrição dos problemas e as restrições do mesmo."

#align(center)[
  *OUTPUT*
]

*O Contexto do Projeto: Sport Clube "Os Beirões"*

O *Sport Clube "Os Beirões"* é o coração pulsante da Vila de São Vicente da Beira.
Fundado em 1948, o clube sobrevive da carolice e da mística local.
O "dono" (presidente e faz-tudo) é o *Sr. Joaquim "Quim" Barrela*, um antigo guarda-redes
que vive para o clube e financia as bolas do seu próprio bolso.

Atualmente, o clube vive um caos logístico: a base de dados dos jogadores resume-se
a um caderno sebento no bolso do Quim e a três ficheiros Excel em computadores
diferentes. O treinador, o Mister Zé, gere as convocatórias por "instinto"
e via WhatsApp, o que resulta frequentemente em jogadores que não aparecem
ou que ficam esquecidos na berma da estrada por falta de boleia nos jogos fora.

*A História do Clube*

#quote[
Com mais de 75 anos de história, "Os Beirões" são conhecidos pela sua mística
e pelo melhor cozido à portuguesa servido após os jogos. O clube viveu o seu
auge nos anos 80, chegando à III Divisão Nacional, mas hoje luta bravamente
nos distritais com um plantel de jovens da terra e veteranos resistentes.

O campo, de relvado sintético já algo gasto, é o ponto de encontro da vila
aos domingos. O Sr. Quim herdou a presidência do pai e prometeu, antes de se
reformar, que traria "ordem e modernidade" àquela casa, garantindo que
nenhum jovem da vila ficasse sem jogar por desorganização da secretaria.
]

*Diagnóstico de Problemas e Restrições*

Para o desenvolvimento do nosso sistema, devemos focar-nos nos seguintes
pontos críticos extraídos da realidade do clube:

#table(
  columns: (30%, 70%),
  [*Área Crítica*], [*Descrição do Problema no S.C. Beirões*],

  [Gestão de Atletas],
  [Informação dispersa (papel/Excel/memória). Dados como contactos e
  validade de inscrições estão constantemente desatualizados.],

  [Calendário],
  [Datas de jogos perdem-se em mensagens de telemóvel; jogadores falham
  compromissos por desconhecimento do calendário.],

  [Operação de Jogo],
  [Dificuldade em gerir convocatórias e registar presenças em treinos;
  o Mister nunca sabe ao certo com quem conta até ao apito inicial.],

  [Comunicação],
  [Ruído excessivo no WhatsApp; informações cruciais (mudanças de hora)
  perdem-se no fluxo de conversas informais.],

  [Logística de Transporte],
  ["Caos das Boleias" em jogos fora; dependência de carros particulares
  de pais/dirigentes sem uma coordenação centralizada.]
)

*Restrições do Sistema*

+ *Baixa Literacia Digital:*  
  O sistema deve ser extremamente intuitivo para que o Sr. Quim e o Mister
  Zé o consigam utilizar sem formação avançada.

+ *Custo Reduzido:*  
  Sendo um clube de província, o orçamento para infraestrutura tecnológica
  (servidores, licenças caras) é quase nulo.

+ *Acesso Mobile:*  
  A solução deve funcionar bem em dispositivos móveis, pois é no campo
  e no balneário que a maioria das ações ocorre.

+ *Resiliência de Dados:*  
  Garantir que a "cabeça do treinador" deixe de ser o único backup
  de informação do clube.

Após analisar o output do agente, verificamos que especificamos pouco o prompt, pois os problemas 
foram pouco desenvolvidos. Por isso pedimos uma revisão através do seguinte prompt:

#align(center)[
  *Prompt*
]

"Desenvolveste pouco os problemas. Adopta uma forma mais descritiva, mas sobre o contexto que tens até agora. Deves desenvolver mais o contexto, com sensivelmente uma página, não utilizando o formato de tabelas ou bullet points. Nesse contexto, devem ser mencionados, de forma lógica e relatando os problemas durante a descrição do contexto.
Não deves alterar as restrições pois parecem adequadas."

#align(center)[
  *Output*
]

"O Sport Clube "Os Beirões" é mais do que uma agremiação desportiva; é o último reduto de
identidade da Vila de São Vicente da Beira. No centro desta instituição está o Sr. Joaquim
"Quim" Barrela, um homem cuja vida se confunde com as linhas de cal do campo. O Sr. Quim é
o presidente, o tesoureiro e, muitas vezes, o próprio jardineiro, movido por uma paixão hereditária
que o faz gastar a reforma em bolas e equipamentos. No entanto, o romantismo de "antigamente" colide
hoje com uma desorganização que ameaça a sobrevivência do clube. O dia a dia n’Os Beirões é um 
labirinto de papelada e esquecimentos. A gestão dos jogadores é o primeiro grande obstáculo: a ficha
de inscrição de um defesa central pode estar num dossier poeirento na sede, enquanto o contacto de
urgência do novo guarda-redes está apenas gravado na memória volátil do Mister Zé, o treinador. Esta
dispersão entre folhas soltas, ficheiros Excel guardados em pens perdidas e o "passa-palavra" faz com 
que, frequentemente, o clube não saiba ao certo quem está legalmente inscrito para o jogo de domingo, 
resultando em dados de idades e posições constantemente desatualizados que baralham a secretaria.

A vida desportiva da vila sofre com uma névoa de incerteza quanto ao calendário. Sem uma plataforma 
central, as datas dos jogos e dos treinos flutuam em mensagens de WhatsApp que se perdem no meio de 
piadas e conversas paralelas. Não é raro um jogador aparecer no campo à hora errada ou, pior, esquecer-
se completamente de um compromisso porque a informação ficou enterrada num grupo de chat silenciado. O 
Mister Zé vive num estado de ansiedade permanente, pois a preparação tática é impossível quando não se 
sabe quem vai aparecer no treino. As convocatórias são um exercício de adivinhação: o treinador lança os 
nomes no grupo, mas as respostas são lentas ou inexistentes, e a ausência de um registo de presenças 
fidedigno impede qualquer avaliação do rendimento ou da assiduidade do plantel ao longo da época.

Esta comunicação fragmentada cria um fosso entre a direção e os atletas. Informações vitais, como a 
alteração da hora de um treino devido à chuva ou um aviso da associação de futebol, perdem-se no ruído 
digital, deixando jogadores à deriva. Mas o problema atinge o seu auge logístico nos fins de 
semana de jogos fora, nas estradas sinuosas da Beira. O clube não tem autocarro próprio, dependendo 
inteiramente da boa vontade dos dirigentes e dos jogadores. O processo de organizar 
as boleias é um caos de última hora: combina-se quem leva quem em cima da hora de partida, o que resulta 
invariavelmente em carros sobrelotados enquanto outros seguem vazios, ou, no pior dos cenários, em 
jogadores que ficam literalmente a pé na praça da vila porque se assumiu que "alguém" lhes daria boleia. 
Tudo é gerido no momento, sem uma lista clara de lugares disponíveis ou necessidades de transporte, 
transformando o que devia ser uma viagem de equipa num pesadelo de coordenação que desgasta a paciência 
do Sr. Quim e a motivação dos atletas.


Este cenário de "carolice" levada ao limite define as fronteiras do nosso projeto. O sistema a 
desenvolver não pode ser apenas uma ferramenta técnica; tem de ser o novo "caderno do Quim", mas digital 
e partilhado. As restrições são claras e intransigentes: a solução deve ser extremamente simples, capaz 
de sobreviver à baixa literacia digital dos seus utilizadores principais e ao orçamento inexistente do 
clube, focando-se na mobilidade e na centralização total da informação para que a mística d’Os Beirões 
não se perca por falta de organização."

#align(center)[
  *Análise*
]

Após uma revisão, acreditamos que o contexto agora proposto suficiente para prosseguir com o processo
porque explica o background do clube, elucidando alguns problemas que este apresenta, sendo que serão utilizados nos próximos processos.

Portanto, optamos por utilizar este contexto e restrições.

#pagebreak()

== Definição do domínio do sistema

Com o intuito de possuir um vocabulário universal para tratar as entidades, explicar
ou evidenciar as suas relações dentro do sistema, e ainda definir,ainda que com pouco
detalhe, algumas restrições em relação às multiplicidades de instâncias das entidades
nas relações dentro do sistema.

Por isso, procedemos a uma primeira proposta feita pelo agente, através do seguinte prompt:

#align(center)[
  *Prompt*
]

```
Com base no contexto selecionado, gera um modelo de domínio que siga o método proposto pelo Prof. António Nestor Ribeiro. Este modelo deve evidenciar as entidades e definir as relações entre elas seguir as restrições, assim como as multiplicidades entre elas.
```

#align(center)[
  *Output*
]

#figure(
  image("../images/modelo_domínio.png"),
  caption: [Modelo de domínio]
)

Após pequenas alterações de nomes de relações mais explicativos, como descrito no método que 
decidimos adotar, decidimos que esta proposta de modelo do agente vai de encontro ao expectável,
porque evidencia as entidades presentes no sistema, com as relações que tornam o sistema coeso e
robusto.

#align(center)[
  *Prompt*
]

Para o contexto anterior, descreve o modelo de domínio em forma de texto. Não faças mais do que evidenciar o modelo. Deves criar a resposta recorrendo apenas a texto. Não utilizes títulos ou pontos.

#align(center)[
  *Output*
]

O modelo de domínio estrutura-se a partir da entidade *Proprietário*, que serve
como base para as especializações *Dirigente*, *Treinador* e *Jogador*, permitindo 
que qualquer um destes intervenientes possua *Viaturas*. Cada *Viatura* está
associada a vários *Lugares* e tem a capacidade de disponibilizar uma *Boleia*. No
que respeita à gestão de informação, tanto o *Dirigente* como o *Treinador* podem 
publicar *Comunicados* para o clube. O *Treinador* é responsável pela criação dos
*Treinos*, os quais permitem rastrear as *Presenças* individuais de cada *Jogador*.
Além disso, o *Treinador* elabora a *Convocatória*, que é dirigida a um *Jogador* e
se refere a um *Jogo* específico, podendo cada convocatória receber uma *Resposta*.
O *Jogo* é definido por uma ou mais *Datas* e pode registar um *Resultado* associado.
*Para* coordenar a logística das viagens, o *Jogo* requer a organização de *Boleias*,
sendo que cada *Boleia* é providenciada por uma *Viatura* e transporta os *Jogadores*
até ao local da partida.

#pagebreak()

== Identificação de stakeholders

Para uma definição dos stackeholders para este projeto, propusemos o seguinte prompt, ao qual se deu o seguinte output:

#align(center)[
 *Prompt* 
]
```
Para saber quais são os indivíduos, grupos ou organizações que serão afetadas pelo outcome do projeto, é necessário, agora, identificar os stackeholders para este projeto.

Deves basear-te no livro Software Engineering, de Ian Somerville para raciocínio, a partir deste ponto.
```

#align(center)[
  *Output*
]
Com base no contexto do Sport Clube "Os Beirões", no modelo de domínio apresentado e seguindo a definição de Ian Sommerville — que identifica stakeholders como quaisquer indivíduos ou organizações que sejam afetados pelo sistema ou que tenham uma influência direta nos seus requisitos — identifiquei os seguintes grupos-chave:

+ *Sr. Joaquim "Quim" Barrela (Presidente e Tesoureiro)*
  
Ligação: É o principal patrocinador e decisor. Atua como o "dono" do processo atual (o caderno físico) e é o responsável final pela sobrevivência do clube.
  
  Impacto: Será o mais beneficiado pela centralização da informação. O sistema reduzirá o seu desgaste pessoal e garantirá que o investimento da sua reforma seja gerido de forma mais eficiente, evitando coimas por inscrições irregulares e garantindo a continuidade da "mística" do clube.

+ *Mister Zé (Treinador)*
  
Ligação: É o utilizador operacional principal. No modelo de domínio, ele é quem cria treinos, convocatórias e comunicações.
  
  Impacto: Terá uma redução direta na sua ansiedade profissional. O sistema permite-lhe passar de uma "adivinhação" para um planeamento tático real, ao ter acesso imediato às presenças e respostas dos jogadores, eliminando o ruído das mensagens de WhatsApp.

+ *Jogadores (Atletas)*
  
Ligação: São os utilizadores finais que alimentam o sistema com dados (respostas a convocatórias e necessidades de transporte) e consomem a informação de calendário.
  
  Impacto: Serão afetados positivamente na sua experiência logística e motivacional. A transparência nas datas e, crucialmente, a organização das boleias, garante que nenhum jogador fique "a pé", aumentando o compromisso com a equipa.

+ *Dirigentes e Proprietários de Viaturas*
  
Ligação: Stakeholders operacionais e logísticos. São eles que disponibilizam os recursos (carros) para viabilizar a atividade do clube fora de casa.
  
  Impacto: Serão afetados pela otimização de recursos. O sistema evitará que uns circulem sobrelotados enquanto outros vão vazios, formalizando a sua contribuição e facilitando a comunicação de avisos da associação através de comunicados oficiais.

+ *Associação de Futebol (Entidade Reguladora)*
  
Ligação: Stakeholder externo (conforme a classificação de Sommerville). Define as regras de inscrição e os calendários oficiais.
  
  Impacto: Embora não use o sistema diretamente, é afetada pela qualidade dos dados. Um sistema organizado garante que o clube cumpra os prazos legais e apresente fichas de jogo atualizadas, reduzindo problemas burocráticos e administrativos para a associação.

Analisando o output do agente, determinamos que, apesar de ser um output correto, não engloba os
desenvolvedores do projeto como stackeholder do projeto, o que nos levou a propor o seguinte
prompt:

#pagebreak()
#align(center)[
  *Prompt*
]
```
Como os condutores serão restritos aos utilizadores internos diretos, não acredito que deva existir mais dirigentes e voluntários.
Deves eliminá-los da definição, e deves colocar ainda a equipa de desenvolvimento.
Além disso, deves separar entre stackholders internos, externos e stakeholders no processo de desenvolvimento.
```
#align(center)[
  *Output*
]

+ Stakeholders Internos (Operacionais e de Gestão)

  - *Sr. Joaquim "Quim" Barrela (Presidente/Dono)*: É o principal patrocinador do projeto. O seu 
    interesse é centralizar a informação ("ordem e modernidade") para garantir que o clube sobreviva e
    funcione sem a sua intervenção constante em detalhes logísticos.

  - *Mister Zé (Treinador)*: É o utilizador principal para as decisões técnicas. Atualmente, depende da sua memória e do WhatsApp. O seu interesse é saber com quem pode contar para treinos e jogos de forma fiável.
  
  - *Jogadores (Atletas)*: São os utilizadores finais que consomem a informação de calendários, convocatórias e logística de transporte. São afetados diretamente pela melhoria da comunicação e pela organização das boleias.
  
  - *Equipa de Secretaria/Administrativa (Mesmo que informal)*: Qualquer pessoa que ajude o Sr. Quim com as fichas de papel ou ficheiros Excel. Estes stakeholders serão afetados pela transição do papel/digital disperso para um sistema único.

+ Stakeholders Externos
  
  - *Associação de Futebol Local/Regional*: Entidade reguladora que define prazos de inscrição e calendários oficiais. O sistema deve garantir que o clube cumpre as normas desta entidade.

+ Stakeholders do Processo de Desenvolvimento
  - *Equipa de Desenvolvimento de Software (Nós)*: Responsáveis por transformar os problemas descritos 
    (caos logístico e de informação) numa solução técnica que respeite as restrições de baixa literacia
    digital e custo reduzido.

Analisando o output do agente, entendeu-se que a sua proposta vai de encontro ao que planeamos
como resposta à definição dos stackholders deste projeto, onde se enquadra aqueles com impacto
direto como o presidente e o treinador, assim como o stackeholder indireto que é a entidade
reguladora que atua sobre o clube. Por fim, a equipa de desenvolvimento, já que será influenciada
também pelo resultado do projeto, direta ou indiretamente.

== Geração de user stories

Passando agora a uma geração de user stories, que ilustrem os problemas vividos por parte de
stakeholders com envolvimento direto no produto/projeto, torna-se numa forma leve de começar o
levantamento de requisitos do sistema.

Com isto em mente, após informar o agente das alterações feitas ao prompt anterior, propusemos o
seguinte *prompt*:

#align(center)[
  *Prompt*
]

```
Baseando nas alterações efetuadas, procede à geração de user stories que ilustrem os problemas sobre os quais vamos trabalhar. Para isso, utiliza como referência o livro Software Enginnering de Ian Somerville.
```

#align(center)[
  *Output*
]
Complementarmente, seguiremos as diretrizes da norma ISO/IEC/IEEE 29148:2018 (que substituiu o antigo padrão IEEE 830) para a engenharia de requisitos, garantindo que cada história seja Verificável, Necessária e Priorizada.

+ *Stakeholder: Sr. Joaquim "Quim" Barrela (Presidente/Administrador)*

    O foco aqui é a transição do "caderno" para o digital, combatendo a dispersão da informação.

    *User Story [US01] - Centralização de Fichas*:

    - História: Enquanto Presidente, eu quero ter uma lista digital única e atualizada de todos os jogadores (nome, idade, posição e contacto), para que eu saiba exatamente quem está legalmente apto para os jogos de domingo sem procurar em dossiers de papel.

    - Justificação: Resolve o problema da "ficha de inscrição num dossier poeirento" e da "memória volátil do Mister Zé". Garante que a secretaria não se baralhe com dados desatualizados.

    - Critério de Aceitação: O sistema deve permitir visualizar a lista completa de jogadores em menos de 3 cliques no telemóvel.

    *User Story [US02] - Comunicados Oficiais*:

    - História: Enquanto Presidente, eu quero publicar avisos oficiais no sistema, para que a informação vital (como avisos da associação) não se perca no ruído e nas piadas dos grupos de WhatsApp.

    - Justificação: Combate o "fosso entre a direção e os atletas" e garante que informações críticas cheguem a todos sem interferência de conversas paralelas.

    - Critério de Aceitação: O comunicado deve aparecer com destaque imediato na página inicial de todos os utilizadores.

+ *Stakeholder: Mister Zé (Treinador)*
  
    O foco é a redução da ansiedade através do planeamento e controlo de assiduidade.

    *User Story [US03] - Gestão de Treinos e Presenças*:

    - História: Enquanto Treinador, eu quero registar as datas dos treinos e marcar quem esteve presente, para que eu possa avaliar o rendimento e a assiduidade do plantel ao longo da época de forma justa.

    - Justificação: Resolve a impossibilidade de preparação tática por não se saber quem aparece no treino. Substitui o "registo inexistente" por um histórico fidedigno.

    - Critério de Aceitação: O registo de presenças para um treino deve ser feito numa única lista de verificação (checkboxes) rápida.

    *User Story [US04] - Convocatória e Resposta Direta*:

    - História: Enquanto Treinador, eu quero lançar a convocatória para o jogo e receber uma confirmação (Sim/Não) de cada jogador, para que eu saiba com antecedência quem estará disponível para o jogo.

    - Justificação: Elimina o "exercício de adivinhação" e as respostas lentas ou inexistentes no chat do WhatsApp.

    - Critério de Aceitação: O sistema deve mostrar um contador em tempo real: "X jogadores confirmados / Y convocados".

+ *Stakeholder: Jogadores (Atletas)*
  
    O foco é a mobilidade e a resolução do caos logístico.

    *User Story [US05] - Consulta de Calendário*:

    - História: Enquanto Jogador, eu quero consultar as datas e horas exatas dos jogos e treinos no meu telemóvel, para que eu não apareça à hora errada nem me esqueça dos compromissos.

    - Justificação: Resolve a "névoa de incerteza" e as mensagens perdidas no chat silenciado.

    - Critério de Aceitação: O calendário deve distinguir claramente entre "Treino" e "Jogo".

    *User Story [US06] - Coordenação de Boleias (O "Pesadelo Logístico")*:

    - História: Enquanto Jogador, eu quero ver quais as viaturas disponíveis para os jogos fora e reservar um lugar, para que eu não fique "a pé" na praça da vila no momento da partida.

    - Justificação: Ataca o ponto fulcral do problema: o caos de última hora e os carros sobrelotados vs. carros vazios nas estradas sinuosas da Beira.

    - Critério de Aceitação: Deve ser visível o número de lugares vagos em cada viatura de um dirigente ou colega.

+ *Stakeholder: Proprietário de Viatura (Dirigente/Jogador)*
  
    O foco é a otimização de recursos e organização da viagem.

    *User Story [US07] - Disponibilização de Transporte*:

    - História: Enquanto Proprietário, eu quero indicar quantos lugares tenho disponíveis no meu carro para um jogo específico, para que a equipa possa organizar o transporte de forma equilibrada.

    - Justificação: Permite ao Sr. Quim e aos outros condutores saberem exatamente a capacidade de transporte total para a deslocação, evitando o stress de última hora.

    - Critério de Aceitação: O proprietário deve poder editar a sua oferta de lugares até à hora de partida.

Resumo Técnico da Abordagem

Estas _User Stories_ seguem o princípio INVEST (Independent, Negotiable, Valuable, Estimable, Small, Testable), frequentemente citado na engenharia de software moderna para garantir que cada funcionalidade é passível de ser desenvolvida de forma ágil, respeitando a restrição de literacia digital reduzida através de interações simples (Sim/Não, Checklists, Listas Visuais).

Dado que a proposta do agente segue a norma ISO 29148 proposta pelo IEEE, e analisando a sua 
concordância com o contexto até agora desenvolvido, concordamos que as _user stories_ irão
suportar a engenharia de requisitos restante. 

== Simulação de entrevistas com stakeholders

Para possuirmos uma base melhor de eliciação de requisitos, simulamos agora entrevistas com os 
stakeholders, no formato de pergunta/entrevista aberta, dado que pretendemos retirar os problemas. Para isso, utilizamos o seguinte prompt:

#align(center)[
  *Prompt*
]

```
Com base no contexto até agora desenvolvido, deves simular entrevistas com os stakeholders.
Estas devem suportar as User Stories e devem concordar com o contexto até agora desenvolvido.
```

#align(center)[
  *Output*
]

=== Entrevista 1: Sr. Joaquim "Quim" Barrela

*Papel:* Presidente, Tesoureiro e "Pai" do Clube.  
*Foco:* [US01], [US02]

#quote[
*Entrevistador:* Sr. Quim, como é que o senhor sabe hoje se o defesa central está regularizado para o jogo?

*Sr. Quim:* Olhe, é um ai-jesus. Tenho de ir à sede, abrir aquele dossier azul que já tem a mola partida e rezar para que a ficha de inscrição esteja lá. Às vezes o Mister Zé diz-me que o rapaz já assinou, mas o papel ficou no carro de outro diretor. Eu gasto a minha reforma em bolas, não posso gastar em multas porque um miúdo jogou sem estar inscrito.

*Entrevistador:* E quando há um aviso importante da Associação de Futebol?

*Sr. Quim:* Eu ponho no grupo de WhatsApp, mas logo a seguir alguém manda um vídeo de um golo ou uma piada, e o meu aviso desaparece. Depois dizem-me: "Ah, Sr. Quim, não vi nada!". Eu precisava de um sítio onde o que eu escrevo ficasse lá pregado, como um edital na praça, mas no telemóvel deles.
]

=== Entrevista 2: Mister Zé

*Papel:* Treinador (Mister).  
*Foco:* [US03], [US04]

#quote[
*Entrevistador:* Mister, qual é a sua maior dificuldade à terça-feira, no dia de treino?

*Mister Zé:* É a incerteza. Eu preparo um exercício tático para dez, e aparecem seis. Ou aparecem doze, mas três esqueceram-se que o treino era às 20h00 e aparecem às 20h30. Não há registo de nada. No fim do mês, o Sr. Quim pergunta-me quem merece jogar e eu tenho de puxar pela cabeça... a memória já falha.

*Entrevistador:* E as convocatórias para domingo?

*Mister Zé:* Um pesadelo. Lanço os nomes no grupo e fico a olhar para o ecrã. Uns respondem logo, outros só no sábado à noite. E há sempre aquele que diz "eu respondi!", mas a mensagem dele ficou perdida no meio de 50 outras. Se eu tivesse um botão de "Sim" ou "Não" para cada um, a minha vida ganhava cinco anos de saúde.
]

=== Entrevista 3: Tiago (Jogador e Proprietário de Viatura)

*Papel:* Defesa Central e condutor voluntário.  
*Foco:* [US05], [US06], [US07]

#quote[
*Entrevistador:* Tiago, já alguma vez ficaste "a pé" para um jogo fora?

*Tiago:* Eu não, porque levo o meu carro, mas já vi colegas meus ficarem na praça da vila a olhar para o ar porque o colega que costuma dar boleia foi direto para o jogo com a namorada e não avisou.

*Entrevistador:* Como organizam as vagas nos carros?

*Tiago:* É na base do grito, minutos antes de sair. "Quem tem lugar?", "Eu tenho dois!", "Ah, mas eu preciso de três!". Acabamos por ir uns todos apertados e outros carros com lugares vazios. É um desperdício de gasolina e paciência. Se eu pudesse dizer na aplicação: "Pessoal, saio da praça às 13h e tenho 3 lugares no meu Clio", escusávamos de andar nesta confusão de última hora.
]

=== Conclusões das Entrevistas vs. User Stories

#table(
  columns: 3,
  align: left,
  [*Insight da Entrevista*], [*User Story Validada*], [*Justificação Técnica*],

  ["Dossier azul com mola partida"], ["*[US01]*"], ["Necessidade de persistência de dados centralizada e acessível."],
  ["O meu aviso desaparece no WhatsApp"], ["*[US02]*"], ["Necessidade de um canal de comunicação unidirecional de alta prioridade."],
  ["Puxar pela cabeça... a memória falha"], ["*[US03]*"], ["Necessidade de um log de presenças para análise de desempenho."],
  ["Um botão de Sim ou Não"], ["*[US04]*"], ["Simplificação da entrada de dados (Baixa Literacia Digital)."],
  ["Ficar na praça a olhar para o ar"], ["*[US06] / [US07]*"], ["Gestão de recursos (lugares em viaturas) para otimização logística."]
)

As entrevistas confirmam que a tecnologia não deve ser um "obstáculo", mas um facilitador de processos que já existem (embora de forma caótica). O foco deve ser a *baixa fricção*.

Analisando o output do agente, acreditamos que a simulação de entrevistas aproxima-se do que 
pretendemos, dado que estas foram especificadas segundo a norma da IEEE.

Com isto, entendemos possuir a base para proceder à eliciação de requisitos.

// Para conduzir as entrevistas de eliciação de requisitos para o sistema do *Sport Clube "Os Beirões"*, utilizaremos a abordagem recomendada por Ian Sommerville. De acordo com o autor, as entrevistas podem ser *fechadas* (com perguntas pré-definidas) ou *abertas* (exploratórias), sendo que o ideal é um equilíbrio que permita aos stakeholders expressar as suas necessidades reais e limitações do domínio.

// Seguem os guiões de entrevista estruturados para os principais stakeholders internos:

// === 1. Entrevista com o Sr. Joaquim "Quim" Barrela (Presidente)

// *Objetivo:* Identificar requisitos de gestão, conformidade e visão estratégica.

// *Pergunta 1 (Gestão de Dados):* "Atualmente, qual é a informação mínima que considera crítica ter sempre à mão sobre um jogador para garantir que ele pode entrar em campo no domingo?"

// *Pergunta 2 (Conformidade):* "Como é que o sistema o deve avisar sobre o fim da validade de exames médicos ou seguros para evitar multas da Associação de Futebol?".

// *Pergunta 3 (Restrições):* "Considerando que o orçamento é limitado, quais são as três funcionalidades sem as quais o clube não pode passar na primeira versão do sistema?".

// *Pergunta 4 (Usabilidade):* "Como prefere receber resumos de gestão: através de um painel visual simples ou de um relatório em texto enviado periodicamente?".



// === 2. Entrevista com o Mister Zé (Treinador)

// *Objetivo:* Elicitar requisitos operacionais de treino, jogo e comunicação tática.

// *Pergunta 1 (Operação):* "Descreva o processo ideal desde que escolhe os convocados até eles confirmarem 
// a presença. O que falha hoje no WhatsApp?".


 
// *Pergunta 2 (Assiduidade):* "No final de um treino, que dados gostaria de registar rapidamente no 
// telemóvel para avaliar o compromisso dos atletas?".


 
// *Pergunta 3 (Urgências):* "Se um treino for cancelado devido ao estado do relvado ou chuva forte, como é 
// que o sistema deve garantir que todos os jogadores recebem o alerta em tempo útil?".


// *Pergunta 4 (Convocatórias):* "Gostaria que o sistema sugerisse automaticamente convocados com base na 
// assiduidade aos treinos da semana?"

// === 3. Entrevista com Representante dos Jogadores/Atletas

// *Objetivo:* Entender a experiência do utilizador final e logística.

// *Pergunta 1 (Comunicação):* "Qual é o maior obstáculo que encontras para saber onde e a que horas é o 
// próximo jogo?".


// *Pergunta 2 (Boleias):* "Como é que o sistema poderia ajudar-te a saber em que carro vais viajar e quem 
// é o teu motorista num jogo fora?".


// *Pergunta 3 (Confirmação):* "Seria útil ter um botão de 'Sim/Não' direto no telemóvel para confirmar a 
// tua presença no próximo treino mal o Mister o marque?".


// *Pergunta 4 (Dados Pessoais):* "Sentir-te-ias confortável em atualizar os teus próprios contactos e 
// dados de morada diretamente no sistema?".


// === Recomendações de Sommerville para estas Entrevistas:

// 1. 
// *Evitar Jargão Técnico:* Como os stakeholders têm baixa literacia digital, as perguntas focam-se em *problemas do negócio* e não em bases de dados ou servidores.


// 2. 
// *Entendimento do Domínio:* Estas perguntas visam retirar a informação da "cabeça do treinador" para modelos de dados formais (ex: calendários, listas de presença).


// 3. 
// *Prototipagem:* Sommerville sugere que estas respostas sejam usadas para criar *mock-ups em papel* (protótipos de baixa fidelidade) para mostrar ao Sr. Quim antes de qualquer código ser escrito.


// É percetível que ainda especificamos pouco os prompts para o agente, o que levou a que não fosse 
// executado o que pretendíamos, sendo necessário passar outro prompt.

// #align(center)[
//   *Prompt*
// ]

// ```
// Não especificamos o que pretendíamos de forma clara. No entanto, aproveitando a resposta, deves agora simular as respostas às perguntas prévias. Deves considerar que apenas adultos jogam no clube. Não deves fazer perguntas sobre o que pretendo a seguir.
// ```

// #align(center)[
//   *Output*
// ]

// Com base nas orientações de *Ian Sommerville* sobre a eliciação de requisitos (especialmente no que toca à compreensão do domínio e às restrições operacionais), apresento a simulação das respostas às entrevistas. Estas respostas refletem a realidade de um clube de província com jogadores adultos e as dificuldades logísticas já descritas.

// ===  Respostas do Sr. Joaquim "Quim" Barrela (Presidente)

// *Resposta 1 (Gestão de Dados):* "Para mim, o fundamental é o Cartão de Cidadão e saber se o seguro desportivo está pago. Já 
// tivemos chatices com a Associação porque um rapaz foi a jogo e o seguro tinha expirado há dois dias. Se eu tiver o nome, o 
// número de inscrição e a data de validade do seguro num sítio onde não se perca o papel, já durmo melhor."

// *Resposta 2 (Conformidade):* "O sistema devia ter uma espécie de 'semáforo'. Se estiver verde, o jogador pode jogar. Se 
// estiver amarelo, faltam dias para o exame médico acabar. Se estiver vermelho, o Mister nem o devia ver na lista para o jogo. 
// Um aviso no meu telemóvel uma semana antes de expirar seria o ideal."

// *Resposta 3 (Restrições):* "Não temos dinheiro para grandes servidores. Tem de ser algo que corra no telemóvel ou num 
// computador velho que temos na sede. E tem de ser simples; se tiver muitos menus, eu e o Mister Zé perdemo-nos logo."

// *Resposta 4 (Usabilidade):* "Prefiro um painel simples, tipo um quadro de avisos digital. Entro e vejo logo: '3 inscrições a 
// expirar' ou '20 jogadores confirmados para domingo'. Não quero ler relatórios compridos."

// ===  Respostas do Mister Zé (Treinador)

// *Resposta 1 (Operação):* "O WhatsApp é uma desgraça. Eu ponho a convocatória e eles começam a mandar 'emojis' e piadas por 
// cima. No fim do dia, tenho de andar a fazer 'scroll' infinito para contar quem disse que vinha. O ideal era eu carregar num 
// botão para convocar e eles carregarem noutro para confirmar, sem conversas pelo meio."

// *Resposta 2 (Assiduidade):* "Gostaria de marcar a falta ou a presença em 30 segundos enquanto eles se vestem. Só o nome do 
// jogador e um 'check'. No fim do mês, queria ver quem falhou mais treinos para decidir quem senta no banco."

// *Resposta 3 (Urgências):* "O alerta tem de ser direto. Se o campo alagar, eu mudo a hora no sistema e o sistema envia logo 
// um aviso 'push' ou uma mensagem automática para todos. Já aconteceu malta vir de aldeias vizinhas e dar com o portão 
// fechado."

// *Resposta 4 (Convocatórias):* "Ajudava, mas a decisão final é minha. O sistema pode sugerir os que treinaram mais, mas eu 
// preciso de poder editar a lista final manualmente."

// ===  Respostas do Representante dos Jogadores (Atleta Adulto)

// *Resposta 1 (Comunicação):* "O maior problema é que às vezes as mudanças de hora são decididas na sede e só chegam ao grupo 
// de WhatsApp horas depois. Ficamos na dúvida se a mensagem que lemos é a última ou se já houve outra. Ter um sítio 'oficial' 
// para consultar o calendário era mel."

// *Resposta 2 (Boleias):* "Como somos todos adultos, cada um desenrasca-se, mas é sempre uma confusão. O ideal era saber: 'O 
// carro do Sr. António tem 2 lugares vagos e sai da praça às 14h00'. Eu marcava o meu lugar lá e o Sr. António já não tinha de 
// esperar por quem não vem."

// *Resposta 3 (Confirmação):* "Sim, muito mais fácil. Receber a notificação e clicar 'Vou' ou 'Não Vou'. Evita ter de escrever 
// no grupo e estar a ler as 50 mensagens dos outros colegas."

// *Resposta 4 (Dados Pessoais):* "Claro. Se eu mudar de número de telemóvel ou de morada, prefiro ir lá e mudar eu mesmo do 
// que estar a pedir ao Sr. Quim para atualizar o Excel dele, que ele nunca atualiza."

// === Análise de Requisitos (Derivada das Entrevistas)

// Seguindo a lógica de Sommerville, estas respostas permitem-nos identificar requisitos funcionais claros:

// + *Gestão de Estado de Inscrição:* O sistema deve validar datas de exames médicos e seguros (Requisito de Sistema).
// + *Mecanismo de Confirmação Binária:* Interface simples para jogadores confirmarem presença em eventos (User Requirement).
// + *Gestão de Inventário de Lugares (Boleias):* Registo de viaturas e ocupação de lugares para deslocações (Logística).
// + *Notificações Críticas:* Sistema de alertas para alterações de última hora (Comunicação).


== Eliciação de requisitos

Passando agora para uma primeira fase de eliciação de requisitos com base nos recursos que possuímos,
propusemos o seguinte prompt ao agente:

#align(center)[
  *Prompt*
]

```
Com base no contexto, procede agora a uma eliciação de requisitos, como descrito no livro de Somerville.
Estes devem ser devidamente justificados sobre a sua origem e deve ser definida uma prioridade de implementação. Deves identificar os requisitos segundo o formato RF e RNF para requisitos funcionais e não funcionais. O número esperado de requisitos deve se encaixar no intervalo de 20 a 30 requisitos.
```

#align(center)[
  *Output*
]

Com base no contexto d’Os Beirões e seguindo as diretrizes de Ian Sommerville para a distinção entre requisitos de utilizador (metas abstratas) e requisitos de sistema (descrições detalhadas da funcionalidade), elaborei a seguinte elicitação.

Esta lista foca-se na simplicidade extrema exigida para combater a baixa literacia digital, enquanto resolve o "caos logístico" identificado nas entrevistas.

#figure(
table(
align:horizon,
columns: (30%, 70%),

[*Requisito de utilizador*],
[O Presidente deve poder centralizar e gerir a informação dos atletas sem recorrer a dossiers físicos.],

[*Fonte*],
[Sr. Quim (Simulação de Entrevista)],

[*Área do sistema*],
[Gestão de Dados Mestres],

[*Requisitos de sistema*],
[
  + O sistema deve permitir o registo de Jogadores com Nome, Data de Nascimento, Posição e Contacto de Urgência.
  + O sistema deve permitir o upload de uma fotografia por jogador para facilitar a identificação visual (essencial para baixa literacia).
  + O sistema deve emitir um alerta visual na ficha do jogador caso a data de validade da inscrição na Associação esteja próxima do fim.
  + O sistema deve permitir a exportação da lista de inscritos para um formato simples (PDF/Imagem) para partilha rápida.
],

[*Relevância para a aplicação*],
[Elimina o "dossier azul de mola partida" e garante que o Sr. Quim tenha os dados legais sempre à mão.]
),
caption: [Gestão Centralizada de Jogadores]
)

#figure(
table(
align:horizon,
columns: (30%, 70%),

[*Requisito de utilizador*],
[A direção e o treinador devem poder comunicar avisos oficiais que não se percam em conversas paralelas.],

[*Fonte*],
[Sr. Quim e Mister Zé (Simulação de Entrevista)],

[*Área do sistema*],
[Comunicação Oficial],

[*Requisitos de sistema*],
[
  + O sistema deve possuir um mural de "Comunicados" na página inicial, visível imediatamente após o login.
  + Cada comunicado deve ter um título, corpo de texto curto e data de publicação automática.
  + O sistema deve permitir filtrar comunicados por categoria (Direção ou Equipa Técnica).
],

[*Relevância para a aplicação*],
[Resolve o problema das informações vitais que ficam enterradas em piadas e vídeos no WhatsApp.]
),
caption: [Mural de Comunicação Unificada]
)

#figure(
table(
align:horizon,
columns: (30%, 70%),

[*Requisito de utilizador*],
[O Treinador deve poder organizar treinos e controlar quem comparece para avaliar o rendimento.],

[*Fonte*],
[Mister Zé (Simulação de Entrevista)],

[*Área do sistema*],
[Gestão Desportiva],

[*Requisitos de sistema*],
[
  + O sistema deve permitir a criação de eventos do tipo "Treino" com data, hora e local.
  + O sistema deve gerar uma lista de presenças automática baseada no plantel ativo.
  + O Treinador deve poder marcar a presença (Visto/Falta) através de um único toque no nome do jogador.
  + O sistema deve calcular a percentagem de assiduidade mensal de cada jogador automaticamente.
],

[*Relevância para a aplicação*],
[Permite ao Mister Zé sair do estado de "adivinhação" e planear exercícios baseados em dados reais de assiduidade.]
),
caption: [Controlo de Treinos e Assiduidade]
)

#figure(
table(
align:horizon,
columns: (30%, 70%),

[*Requisito de utilizador*],
[O sistema deve resolver o caos das convocatórias e garantir respostas rápidas dos atletas.],

[*Fonte*],
[Mister Zé e Jogadores (Simulação de Entrevista)],

[*Área do sistema*],
[Gestão de Competição],

[*Requisitos de sistema*],
[
  + O sistema deve permitir associar uma "Convocatória" a um "Jogo" específico.
  + O Jogador deve visualizar apenas dois botões grandes na sua área de convocatória: "Vou" (Confirmar) ou "Não Vou" (Recusar).
  + O sistema deve permitir ao Jogador adicionar uma nota curta de justificação em caso de recusa.
  + O sistema deve apresentar ao Treinador um resumo: "Confirmados: X | Recusados: Y | Sem Resposta: Z".
],

[*Relevância para a aplicação*],
[Garante que o Treinador saiba com quem contar para o domingo antes do dia do jogo.]
),
caption: [Processo de Convocatória Digital]
)

#figure(
table(
align:horizon,
columns: (30%, 70%),

[*Requisito de utilizador*],
[Os utilizadores devem poder organizar o transporte para jogos fora de forma equitativa e antecipada.],

[*Fonte*],
[Tiago e Contexto Logístico],

[*Área do sistema*],
[Logística de Transporte (Boleias)],

[*Requisitos de sistema*],
[
  + O sistema deve permitir que Proprietários (Dirigentes/Jogadores) registem a sua Viatura e o número de lugares disponíveis.
  + O sistema deve associar "Boleias" a um "Jogo" específico fora de casa.
  + O sistema deve permitir que um Jogador convocado reserve um lugar vago numa das viaturas listadas.
  + O sistema deve bloquear reservas numa viatura quando a lotação (Lugares) for atingida.
  + O sistema deve gerar um mapa de transporte indicando claramente quem vai em que carro.
],

[*Relevância para a aplicação*],
[Elimina o "pesadelo de coordenação" na praça da vila e evita carros sobrelotados ou jogadores esquecidos.]
),
caption: [Gestão de Boleias e Viaturas]
)

=== Requisitos não funcionais

#figure(
table(
align:horizon,
columns: (30%, 70%),

[*Requisito de utilizador*],
[A interface deve ser extremamente fácil de usar, mesmo para quem não tem facilidade com tecnologia.],

[*Fonte*],
[Contexto (Baixa Literacia Digital)],

[*Área do sistema*],
[Requisitos Não Funcionais (Usabilidade)],

[*Requisitos de sistema*],
[
  + A interface deve utilizar ícones autoexplicativos (ex: uma bola para treinos, um carro para boleias) em conjunto com texto.
  + O sistema deve ser desenhado sob a filosofia "Mobile-First", garantindo que todos os botões tenham dimensões mínimas de 44x44 pixels para fácil toque.
  + O contraste das cores deve seguir as normas de acessibilidade para facilitar a leitura sob luz solar (no campo).
],

[*Relevância para a aplicação*],
[Condição *sine qua non* para a sobrevivência do projeto num ambiente de "carolice" e baixa literacia.]
),
caption: [Usabilidade e Acessibilidade]
)

#figure(
table(
align:horizon,
columns: (30%, 70%),

[*Requisito de utilizador*],
[O sistema deve ser gratuito de manter e funcionar de forma fiável.],

[*Fonte*],
[Contexto (Orçamento Inexistente)],

[*Área do sistema*],
[Requisitos Não Funcionais (Operacionais)],

[*Requisitos de sistema*],
[
  + O sistema deve ser alojado em infraestrutura de "Free Tier" (ex: Firebase, Vercel ou similar).
  + O tempo de carregamento da página inicial não deve exceder os 3 segundos em ligações 3G/4G (comum nas estradas da Beira).
  + O sistema deve garantir a persistência dos dados (Backups automáticos diários na cloud).
],

[*Relevância para a aplicação*],
[Garante que o clube não tenha custos fixos que não pode suportar e que a informação não se perca como os ficheiros Excel em pens perdidas.]
),
caption: [Fiabilidade e Restrições de Custo]
)

Após uma análise do output, é notável que existe ambiguidade nos requisitos do utilizador,
que necessita de refinamento. Como irá ser feito no próximo sub capítulo, entendemos que podemos utilizar a resposta como base para prosseguir para o refinamento.



// Com base no livro @sommerville2010software  de Ian Sommerville, o processo de
// *elicitação de requisitos* deve transformar as necessidades recolhidas nas
// entrevistas e no contexto organizacional em especificações formais.

// Seguindo a taxonomia de Sommerville, os requisitos são divididos em
// *Funcionais (RF)* — o que o sistema deve fazer — e *Não Funcionais (RNF)* —
// propriedades e restrições do sistema.

// A prioridade é definida como:

// - *Alta*: crítico para o funcionamento do sistema
// - *Média*: importante, mas não impeditivo
// - *Baixa*: desejável


// == Requisitos Funcionais (RF)

// #figure(
  
//   table(
//     columns: (auto, 4fr, 3fr, auto),
//     align: (left, left, left, center),
  
//     table.header(
//       [*ID*],
//       [*Descrição do Requisito*],
//       [*Origem / Justificação*],
//       [*Prioridade*]
//     ),
  
//     [RF01], [O sistema deve permitir o registo de atletas com nome, data de nascimento e CC.], [*Sr. Quim:* Necessidade de centralizar o "caderno" físico.], [Alta],
//     [RF02], [O sistema deve armazenar a data de validade do exame médico de cada atleta.], [*Sr. Quim:* Evitar multas da Associação.], [Alta],
//     [RF03], [O sistema deve armazenar o estado do seguro desportivo de cada atleta.], [*Sr. Quim:* Garantir legalidade em jogo.], [Alta],
//     [RF04], [O sistema deve emitir alertas visuais (cores) para documentos a expirar (15 dias antes).], [*Sr. Quim:* Necessidade de um "semáforo" de controlo.], [Alta],
//     [RF05], [O sistema deve permitir ao Mister Zé criar eventos de treino com data, hora e local.], [*Mister Zé:* Substituir o caos do WhatsApp.], [Alta],
//     [RF06], [O sistema deve permitir ao Mister Zé criar convocatórias para jogos oficiais.], [*Mister Zé:* Formalizar quem deve comparecer ao jogo.], [Alta],
//     [RF07], [O atleta deve poder confirmar ou declinar a presença num jogo/treino via sistema.], [*Jogadores:* Evitar o "scroll" infinito no WhatsApp.], [Alta],
//     [RF08], [O sistema deve listar em tempo real quem confirmou presença no próximo evento.], [*Mister Zé:* Saber com quem conta antes do apito inicial.], [Alta],
//     [RF09], [O sistema deve permitir registar a assiduidade (presenças) após cada treino.], [*Mister Zé:* Avaliar o compromisso dos atletas para decisões táticas.], [Média],
//     [RF10], [O sistema deve permitir o registo de viaturas de voluntários com o número de lugares.], [*Contexto/Logística:* Resolver o "Caos das Boleias".], [Alta],
//     [RF11], [O atleta deve poder reservar um lugar numa viatura disponível para jogos fora.], [*Jogadores:* Garantir que ninguém "fica a pé na praça".], [Alta],
//     [RF12], [O sistema deve gerar uma lista de passageiros por viatura para o coordenador.], [*Dirigentes:* Organização logística da viagem.], [Média],
//     [RF13], [O sistema deve permitir o envio de notificações de emergência (ex: treino cancelado).], [*Mister Zé:* Comunicar alterações de última hora eficientemente.], [Alta],
//     [RF14], [O atleta deve poder atualizar o seu próprio contacto telefónico e morada.], [*Jogadores:* Descentralizar a manutenção de dados básicos.], [Média],
//     [RF15], [O sistema deve impedir a convocatória de atletas com "estado vermelho" (docs fora da validade).], [*Sr. Quim:* Bloqueio de segurança contra erros humanos.], [Média],
//     [RF16], [O sistema deve apresentar um painel (Dashboard) de resumo na página inicial.], [*Sr. Quim:* Visualização rápida de métricas de gestão.], [Baixa],
//     [RF17], [O sistema deve permitir filtrar atletas por posição (ex: Defesa, Avançado).], [*Mister Zé:* Facilitar a escolha de convocados.], [Baixa],
//     [RF18], [O sistema deve permitir exportar a lista de convocados em formato PDF.], [*Secretaria:* Necessidade de imprimir para afixar ou entregar ao delegado.], [Média],
//   ),
//   caption: [Requisitos funcionais do sistema]
// )
// #figure(
  
//   table(
//     columns: (auto, 4fr, 3fr, auto),
//     align: (left, left, left, center),

//     table.header(
//       [*ID*],
//       [*Descrição do Requisito*],
//       [*Origem / Justificação*],
//       [*Prioridade*]
//     ),

//     [RNF01], [Usabilidade: O sistema deve ter no máximo 3 cliques para as funções principais.], [*Restrição:* Baixa literacia digital dos utilizadores (Quim/Zé).], [Alta],
//     [RNF02], [Disponibilidade: O sistema deve estar acessível 24/7 via web/mobile.], [*Contexto:* Decisões de última hora e consultas em campo.], [Alta],
//     [RNF03], [Portabilidade: A interface deve ser Responsive (adaptável a smartphones).], [*Restrição:* Uso intensivo no balneário e no campo.], [Alta],
//     [RNF04], [Segurança: O acesso deve ser protegido por autenticação (username/password).], [*Legal:* Proteção de dados pessoais (RGPD).], [Alta],
//     [RNF05], [Desempenho: O tempo de resposta para confirmação de presença deve ser < 2 seg.], [*Jogadores:* Rapidez de uso para evitar o regresso ao WhatsApp.], [Média],
//     [RNF06], [Custo: O sistema deve ser alojado em infraestrutura de baixo custo (ex: Free Tier).], [*Restrição:* Orçamento quase nulo do clube.], [Alta],
//     [RNF07], [Fiabilidade: O sistema não deve perder dados em caso de falha de ligação súbita.], [*Contexto:* Redes móveis instáveis em zonas de província.], [Média],
//     [RNF08], [Privacidade: Jogadores não devem ver os dados sensíveis (CC/Morada) de outros.], [*Ética/Legal:* Divisão de papéis (Admin vs Utilizador).], [Alta],
//     [RNF09], [Simplicidade Visual: Uso de ícones claros e cores contrastantes para o "semáforo".], [*Sr. Quim:* Preferência por painéis visuais simples.], [Média],

//   ),
//   caption: [Requisitos não funcionais do sistema]
// )

// Após analisar o output do agente, optamos por tomar como base para prosseguir, dado que iremos agora refinar os requisitos, apesar de entendermos que deverá ser necessário poucos ajustes.

== Refinamento de requisitos ambíguos

#align(center)[
  *Prompt*
]

```
Com tudo o que foi gerado até agora, deves proceder a uma eliciação de requisitos funcionais e não funcionais, segundo a norma e a descrição de Ian Somerville. Deves dispor no formato de tabela, destilando requisitos de utilizador, e para os quais eliciar requisitos de sistema.

A tabela deve possuir, pelo menos, duas colunas, onde as linhas evidenciam

- Requisito de utilizador

- Fonte

- Área do sistema

- Requisitos do sistema

- Relevância para a aplicação

Caso a norma indique outras informação, deves seguir a norma.

É esperado que seja possível eliciar de 20 a 30 requisitos funcionais e não funcionais,

sendo que cada requisito do utilizador deve gerar alguns requisitos de sistema.

Os requisitos não devem possuir ambiguidades, sendo que um requisito de gestão de algo é ambíguo, mas 4 requisitos de CRUD não possuem ambiguidades.
```

#align(center)[
  *Output*
]


=== Requisitos Funcionais (RF)
#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Presidente deve ser capaz de registar novos jogadores no sistema.],
[Fonte], [Sr. Quim (Entrevista - Problema dos dossiers poeirentos)],
[Área do sistema], [Gestão de Plantel],
[Requisitos de sistema], [
+ O sistema deve disponibilizar um formulário de inserção de dados.
+ O utilizador deve fornecer: Nome Completo, Data de Nascimento, Posição Preferencial e Contacto Telefónico.
+ O sistema deve validar se o campo "Nome" e "Contacto" estão preenchidos antes de guardar.
+ O sistema deve gerar um identificador único para o jogador após o sucesso da operação.
],
[Relevância para a aplicação], [Essencial para centralizar a informação que atualmente está dispersa em papéis e dossiers.]
),
caption: [RF01 - Registo de Jogadores]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Presidente deve poder consultar e editar os dados dos jogadores inscritos.],
[Fonte], [Sr. Quim (Contexto - Dados de idades e posições desatualizados)],
[Área do sistema], [Gestão de Plantel],
[Requisitos de sistema], [
+ O sistema deve listar todos os jogadores por ordem alfabética de nome.
+ O sistema deve permitir a alteração de qualquer campo (exceto ID único) de um jogador existente.
+ O sistema deve guardar a data da última atualização de cada ficha de jogador.
],
[Relevância para a aplicação], [Garante que a secretaria tenha dados fidedignos para as fichas de jogo de domingo.]
),
caption: [RF02 - Consulta e Atualização de Jogadores]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve poder criar eventos de treino no calendário.],
[Fonte], [Mister Zé (Entrevista - Incerteza no calendário)],
[Área do sistema], [Planeamento Desportivo],
[Requisitos de sistema], [
+ O sistema deve permitir inserir a data e a hora de início do treino.
+ O sistema deve permitir selecionar o local do treino (Campo Principal ou Sintético).
+ O sistema deve impedir a criação de treinos em datas passadas.
],
[Relevância para a aplicação], [Combate a "névoa de incerteza" sobre as datas dos treinos que se perdem no WhatsApp.]
),
caption: [RF03 - Criação de Treinos]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve registar as presenças dos jogadores em cada treino.],
[Fonte], [Mister Zé (Contexto - Ausência de registo fidedigno de assiduidade)],
[Área do sistema], [Controlo de Rendimento],
[Requisitos de sistema], [
+ Para cada treino criado, o sistema deve apresentar a lista de todos os jogadores ativos.
+ O sistema deve permitir marcar cada jogador como "Presente" ou "Ausente" através de uma caixa de seleção.
+ O sistema deve permitir adicionar uma nota de texto curta (ex: "Lesionado") ao registo de presença.
],
[Relevância para a aplicação], [Permite ao treinador avaliar de forma justa a assiduidade e o compromisso dos atletas.]
),
caption: [RF04 - Registo de Presenças]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve criar convocatórias para jogos oficiais.],
[Fonte], [Mister Zé (Entrevista - "Exercício de adivinhação")],
[Área do sistema], [Operações de Jogo],
[Requisitos de sistema], [
+ O sistema deve permitir selecionar um Jogo previamente criado.
+ O utilizador deve selecionar os jogadores a convocar a partir da lista geral de inscritos.
+ O sistema deve enviar uma notificação interna aos jogadores selecionados.
],
[Relevância para a aplicação], [Formaliza o processo de convocatória, retirando-o do ruído das conversas paralelas.]
),
caption: [RF05 - Criação de Convocatória]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Jogador deve responder à convocatória (Confirmar/Recusar).],
[Fonte], [Atleta Tiago (Entrevista - Botão de Sim ou Não)],
[Área do sistema], [Operações de Jogo],
[Requisitos de sistema], [
+ O sistema deve apresentar ao jogador as opções "Vou" e "Não Vou" para cada convocatória pendente.
+ O sistema deve registar a resposta e a hora em que foi efetuada.
+ O sistema deve permitir que o jogador altere a resposta até 12 horas antes do jogo.
],
[Relevância para a aplicação], [Dá ao treinador a certeza de quem estará disponível para o jogo com antecedência.]
),
caption: [RF06 - Resposta à Convocatória]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Proprietário deve disponibilizar lugares na sua viatura para boleia.],
[Fonte], [Contexto (Caos de última hora nas viagens)],
[Área do sistema], [Logística de Transporte],
[Requisitos de sistema], [
+ O utilizador deve selecionar a sua viatura registada e associá-la a um Jogo específico.
+ O utilizador deve indicar o número de lugares disponíveis para transporte (excluindo o condutor).
+ O sistema deve apresentar a lista de lugares como "Vagos".
],
[Relevância para a aplicação], [Ponto central para resolver a desorganização das viagens para jogos fora.]
),
caption: [RF07 - Oferta de Boleia]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Jogador deve poder reservar um lugar numa viatura disponível.],
[Fonte], [Contexto (Jogadores que ficam "a pé" na praça da vila)],
[Área do sistema], [Logística de Transporte],
[Requisitos de sistema], [
+ O sistema deve listar todas as viaturas com lugares vagos para o jogo selecionado.
+ O jogador deve selecionar uma viatura para efetuar a reserva.
+ O sistema deve decrementar o número de lugares vagos da viatura após a reserva.
+ O sistema deve impedir reservas em viaturas com 0 lugares vagos.
],
[Relevância para a aplicação], [Garante que todos os jogadores tenham transporte confirmado antes da hora de partida.]
),
caption: [RF08 - Reserva de Lugar em Boleia]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Dirigente deve publicar comunicados oficiais para todos os membros.],
[Fonte], [Sr. Quim (Entrevista - Informação perdida no WhatsApp)],
[Área do sistema], [Comunicação Centralizada],
[Requisitos de sistema], [
+ O sistema deve disponibilizar um campo de título e um corpo de texto para o comunicado.
+ O sistema deve marcar o comunicado com a data de publicação e o nome do autor.
+ O sistema deve permitir anexar um ficheiro PDF (opcional).
],
[Relevância para a aplicação], [Cria um canal oficial de comunicação, eliminando o fosso entre direção e atletas.]
),
caption: [RF09 - Publicação de Comunicados]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [Todos os utilizadores devem autenticar-se para aceder ao sistema.],
[Fonte], [Contexto (Necessidade de centralização e segurança de dados)],
[Área do sistema], [Segurança e Acessos],
[Requisitos de sistema], [
+ O sistema deve solicitar o contacto telefónico e uma palavra-passe.
+ O sistema deve validar as credenciais contra a base de dados de utilizadores ativos.
+ O sistema deve redirecionar o utilizador para o seu perfil específico (Treinador, Jogador, Dirigente).
],
[Relevância para a aplicação], [Protege os dados sensíveis dos jogadores e garante que as operações são feitas pelos perfis corretos.]
),
caption: [RF10 - Autenticação]
)

=== Requisitos Não Funcionais (RNF)
#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O sistema deve ser extremamente fácil de usar por pessoas com pouca experiência digital.],
[Fonte], [Contexto (Baixa literacia digital dos utilizadores principais)],
[Área do sistema], [Usabilidade],
[Requisitos de sistema], [
+ A interface deve utilizar ícones grandes e texto com contraste elevado.
+ Todas as ações principais (Confirmar Jogo, Reservar Boleia) não devem exigir mais de 3 toques no ecrã.
+ O sistema deve evitar jargão técnico, usando termos como "Ir ao Jogo" em vez de "Submeter Resposta Boolean".
],
[Relevância para a aplicação], [Crítico para a sobrevivência do projeto; se for complexo, os utilizadores voltarão ao papel.]
),
caption: [RNF01 - Simplicidade de Interface]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O sistema deve funcionar perfeitamente em telemóveis antigos e com pouca internet.],
[Fonte], [Contexto (Foco na mobilidade e orçamento inexistente)],
[Área do sistema], [Desempenho e Disponibilidade],
[Requisitos de sistema], [
+ O tamanho total da aplicação/página inicial não deve exceder 2MB.
+ O sistema deve carregar a lista de convocatórias em menos de 3 segundos em redes 3G.
+ O sistema deve ser responsivo para ecrãs pequenos (largura mínima de 320px).
],
[Relevância para a aplicação], [Permite que os jogadores consultem informações no campo ou na praça da vila.]
),
caption: [RNF02 - Otimização Móvel]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [Os dados dos jogadores (contactos e moradas) devem estar protegidos.],
[Fonte], [Engenharia de Software (Segurança/Privacidade)],
[Área do sistema], [Segurança de Dados],
[Requisitos de sistema], [
+ As palavras-passe devem ser armazenadas utilizando algoritmos de cifra (hashing) seguros.
+ Apenas utilizadores com perfil "Presidente" ou "Treinador" podem ver os números de telefone privados dos jogadores.
],
[Relevância para a aplicação], [Cumprimento ético e legal (RGPD), evitando a exposição indevida de dados pessoais.]
),
caption: [RNF03 - Proteção de Dados]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O custo de manutenção do sistema deve ser nulo ou residual.],
[Fonte], [Contexto (Orçamento inexistente do clube)],
[Área do sistema], [Arquitetura],
[Requisitos de sistema], [
+ O sistema deve ser alojado em serviços de "Free Tier" (ex: Firebase, Vercel ou Supabase).
+ O sistema deve utilizar uma base de dados que não gere custos por volumes de dados inferiores a 1GB.
],
[Relevância para a aplicação], [Inviabiliza o projeto se o Sr. Quim tiver de pagar mensalidades elevadas.]
),
caption: [RNF04 - Eficiência de Custos]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [A informação sobre as boleias deve estar sempre atualizada em tempo real.],
[Fonte], [Contexto (Evitar carros sobrelotados ou jogadores esquecidos)],
[Área do sistema], [Confiabilidade],
[Requisitos de sistema], [
+ Sempre que um lugar é reservado, o sistema deve atualizar a contagem global imediatamente (Sincronização em tempo real).
+ Se dois jogadores tentarem reservar o último lugar ao mesmo tempo, o sistema deve garantir que apenas o primeiro pedido é processado (Controlo de concorrência).
],
[Relevância para a aplicação], [Evita falhas logísticas graves no momento da partida para os jogos.]
),
caption: [RNF05 - Integridade Logística]
)

Nota Final: Esta eliciação cobre os processos críticos de gestão de plantel, logística de transporte e planeamento desportivo, transformando os problemas de "carolice" numa estrutura digital sustentável.


Analisando a resposta do agente, a equipa concordou que está em falta um requisito funcional para
remoção de utilizadores, caso alguém queira sair do clube. Por isso, propusemos o seguinte prompt.

#align(center)[
  *Prompt*
]

```
Está em falta um requisito funcional para a remoção de um utilizador do sistema. Deves adicionar e rever outros requisitos que estejam em falta, justificando cada um e indicando a fonte de derivação, que apenas deve advir do contexto até então desenvolvido
```

#align(center)[
  *Output*
]

Para completar a eliciação e garantir que o sistema cobre todas as lacunas identificadas no contexto — especialmente a segurança operacional e a gestão de imprevistos — adicionei o requisito de remoção solicitado e derivei outros quatro requisitos críticos que estavam em falta.

As fontes de derivação focam-se nos problemas específicos do texto: o contacto de urgência "volátil", as alterações por causa da chuva e a gestão das viaturas privadas.

Novos Requisitos Funcionais (RF)
#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Presidente deve poder remover utilizadores que já não pertençam ao clube.],
[Fonte], [Derivação Lógica (Contexto: "Inscrição num dossier poeirento" implica necessidade de limpeza).],
[Area do sistema], [Gestão de Utilizadores],
[Requisitos de sistema], [
+ O sistema deve permitir ao administrador selecionar um utilizador e marcar a conta como "Inativa".
+ O sistema deve impedir que utilizadores removidos/inativos iniciem sessão.
+ O sistema deve manter os dados históricos (presenças e resultados) associados ao utilizador para fins estatísticos, mas ocultá-lo das listas de convocatórias e transporte.
],
[Relevância para a aplicação], [Evita que a base de dados fique "poeirenta" e desorganizada com membros que já abandonaram a vila ou o clube.]
),
caption: [RF11 - Remoção de Utilizadores]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador e o Presidente devem ter acesso imediato ao contacto de urgência de cada jogador.],
[Fonte], [Contexto ("Contacto de urgência do novo guarda-redes está apenas gravado na memória volátil do Mister Zé").],
[Area do sistema], [Segurança e Saúde],
[Requisitos de sistema], [
+ O formulário de registo de jogador deve incluir obrigatoriamente um campo "Contacto de Emergência" (Nome e Telefone).
+ O sistema deve exibir um botão de "Chamada de Emergência" no perfil de cada jogador, visível apenas para a Direção e Treinador.
+ Ao clicar no botão, o telemóvel do utilizador deve iniciar automaticamente a chamada para o contacto registado.
],
[Relevância para a aplicação], [Resolve diretamente a falha de segurança mencionada no contexto, garantindo que em caso de lesão a informação não dependa da memória de ninguém.]
),
caption: [RF12 - Gestão de Contactos de Emergência]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve poder cancelar ou alterar a hora de eventos (treinos/jogos) de forma rápida.],
[Fonte], [Contexto ("Alteração da hora de um treino devido à chuva... deixa jogadores à deriva").],
[Area do sistema], [Planeamento Desportivo],
[Requisitos de sistema], [
+ O sistema deve permitir editar a data, hora ou estado (Ativo/Cancelado) de qualquer evento criado.
+ Ao alterar ou cancelar um evento, o sistema deve marcar o evento visualmente no calendário de todos os utilizadores com a etiqueta "CANCELADO" ou "ALTERADO".
+ O sistema deve gerar um alerta visual na página inicial do jogador para mudanças ocorridas nas últimas 24 horas.
],
[Relevância para a aplicação], [Evita que jogadores apareçam no campo à hora errada ou debaixo de chuva por falta de aviso centralizado.]
),
caption: [RF13 - Gestão de Alterações de Última Hora]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [Os Proprietários devem poder remover ou editar as suas viaturas e lugares disponíveis.],
[Fonte], [Contexto ("Tudo é gerido no momento... sem uma lista clara de lugares").],
[Area do sistema], [Logística de Transporte],
[Requisitos de sistema], [
+ O sistema deve permitir ao proprietário eliminar uma viatura registada (ex: venda do carro).
+ O sistema deve permitir alterar o número de lugares disponíveis para uma viagem específica, caso o condutor precise de transportar carga ou família.
+ Se a remoção de lugares afetar reservas já feitas, o sistema deve listar os jogadores que ficaram sem lugar para que o Treinador possa intervir.
],
[Relevância para a aplicação], [Dá flexibilidade à logística, garantindo que a lista de lugares disponíveis é real e não uma estimativa fixa.]
),
caption: [RF14 - Gestão de Ativos de Transporte]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve poder registar o resultado final dos jogos oficiais.],
[Fonte], [Contexto ("A ausência de um registo fidedigno... impede qualquer avaliação do rendimento").],
[Area do sistema], [Operações de Jogo],
[Requisitos de sistema], [
+ O sistema deve disponibilizar campos numéricos para "Golos Marcados" e "Golos Sofridos" após a hora de fim do jogo.
+ O sistema deve permitir adicionar uma breve "Crónica do Jogo" para memória futura.
+ O sistema deve atualizar automaticamente o histórico de vitórias/derrotas do clube.
],
[Relevância para a aplicação], [Transforma o sistema no verdadeiro "caderno do Quim", preservando a história desportiva da Vila de São Vicente da Beira.]
),
caption: [RF15 - Registo Histórico de Resultados]
)

*Justificação da Revisão*

Ao rever os requisitos anteriores à luz destas adições, garanto que:

*Segurança*: O RF12 ataca o problema mais grave de saúde/segurança relatado.

*Flexibilidade*: O RF13 e RF14 reconhecem que a vida na Beira é imprevisível (chuva, carros avariados).

*Ciclo de Vida*: O RF11 fecha o ciclo de vida do utilizador no sistema (Entrada -> Participação -> Saída).

Após analisar o output, a equipa de desenvolvimento entendeu que, com os requisitos adicionados


// Como entendemos que alguns requisitos propostos possuiriam ambiguidades, que levariam a múltiplas
// interpretações em estágios mais avançados do desenvolvimento, e como pretendemos não ter de alterar
// requisitos posteriormente, para não atrasar o processo, propusemos o seguinte prompt ao agente

// #align(center)[
//   *Prompt*
// ]

// ```
// Dada a possibilidade da existência dos requisitos propostos estarem possuírem ambiguidades, deverás agora examinar cada um dos requisitos, retirando-lhes ambiguidades que possam ter impacto posteriormente no desenvolvimento, através de adição, remoção ou edição daqueles que entendas que sejam ambíguos, justificando o porque da mesma ambiguidade.
// ```
// #pagebreak()

// #align(center)[
//   *Output*
// ]

// === Refinamento de Requisitos Funcionais (RF)

// #figure(

//   table(
//     columns: (auto, 4fr, 4fr),
//     align: (left, left, left),

//     table.header(
//       [*ID*],
//       [*Requisito Refinado (Sem Ambiguidade)*],
//       [*Justificação da Ambiguidade Original*],
//     ),

//     [*RF01*],
//     [O sistema deve permitir o registo de atletas contendo obrigatoriamente: Nome Completo, Data de Nascimento, Número do Cartão de Cidadão e Número de Telemóvel.],
//     [*Ambiguidade:* "Informação básica" ou "registo" é vago. Sem definir campos obrigatórios, a base de dados pode ficar incompleta.],

//     [*RF02*],
//     [O sistema deve permitir o upload de uma imagem ou PDF do exame médico e o registo da sua data de validade.],
//     [*Ambiguidade:* "Armazenar data" não esclarecia se era apenas o texto ou prova documental.],

//     [*RF04*],
//     [O sistema deve apresentar na página inicial um ícone vermelho para atletas com documentos expirados e amarelo para documentos a expirar em 15 dias ou menos.],
//     [*Ambiguidade:* "Alerta visual" é subjetivo. Precisamos definir a localização (Dashboard) e a regra exata (15 dias).],

//     [*RF05*],
//     [O sistema deve permitir ao Mister Zé criar treinos, definindo Data, Hora de Início, Hora de Fim e Campo (Principal ou Secundário).],
//     [*Ambiguidade:* "Local" e "Hora" podiam ser interpretados apenas como texto livre; campos fixos ajudam na filtragem.],

//     [*RF07*],
//     [O atleta deve selecionar as opções "Vou" ou "Não Vou" numa lista de convocatória ativa, alterando o seu estado instantaneamente no painel do treinador.],
//     [*Ambiguidade:* "Confirmar via sistema" não descrevia o mecanismo. Podia ser um chat ou um botão.],

//     [*RF10*],
//     [O sistema deve permitir que Dirigentes e Jogadores registem uma viatura, indicando a Marca/Modelo e o número de lugares disponíveis para boleia (excluindo o condutor).],
//     [*Ambiguidade:* "Registo de viaturas" não especificava quem podia registar nem se os lugares incluíam o motorista.],

//     [*RF11*],
//     [O sistema deve permitir ao atleta reservar um lugar vago numa viatura, diminuindo automaticamente a contagem de lugares disponíveis dessa viatura.],
//     [*Ambiguidade:* "Poder reservar" era vago quanto ao impacto no sistema (contagem de lugares).],

//     [*RF13*],
//     [O sistema deve permitir ao Mister Zé enviar uma notificação do tipo Push e aviso interno no sistema para todos os atletas em caso de cancelamento de evento.],
//     [*Ambiguidade:* "Envio de notificações" não definia o canal (SMS, Email, App?). Optou-se por Push por ser custo zero.],

//     [*RF15*],
//     [O sistema deve impedir tecnicamente que um atleta com exame médico ou seguro expirado apareça na lista de seleção para convocatórias de jogos.],
//     [*Ambiguidade:* "Estado vermelho" era uma metáfora visual; aqui define-se uma regra de negócio impeditiva.],

//     [*RF18*],
//     [O sistema deve gerar um ficheiro PDF formatado com a lista de nomes e números de CC dos convocados, pronto para impressão.],
//     [*Ambiguidade:* "Exportar" podia significar um ficheiro de dados bruto (CSV) ou um documento visual.],

//   ),
//   caption: [Refinamento de requisitos funcionais]
// )

// === Refinamento de Requisitos Não Funcionais (RNF)

// #figure(

//   table(
//     columns: (auto, 4fr, 4fr),
//     align: (left, left, left),

//     table.header(
//       [*ID*],
//       [*Requisito Refinado (Sem Ambiguidade)*],
//       [*Justificação da Ambiguidade Original*],
//     ),

//     [*RNF01*],
//     [Usabilidade: A partir do ecrã principal, as funções de "Confirmar Presença" e "Ver Próximo Jogo" não devem exigir mais de 2 interações (toques/cliques).],
//     [*Ambiguidade:* "3 cliques" sem um ponto de partida definido é impossível de testar.],

//     [*RNF04*],
//     [Segurança: O sistema deve exigir autenticação por PIN de 4 dígitos ou password, garantindo que um jogador não possa editar dados de outro.],
//     [*Ambiguidade:* "Protegido por autenticação" é vago. O PIN é mais adequado à baixa literacia digital do Sr. Quim.],

//     [*RNF05*],
//     [Desempenho: Após o clique em "Confirmar", a base de dados deve ser atualizada e o feedback visual de sucesso deve surgir em menos de 1 segundo em rede 4G.],
//     [*Ambiguidade:* "< 2 seg" sem especificar as condições de rede é uma métrica incompleta.],

//     [*RNF06*],
//     [Custo: O sistema deve ser desenvolvido utilizando tecnologias Open Source e alojamento em Free Tier (custo mensal zero para o clube).],
//     [*Ambiguidade:* "Custo reduzido" é relativo. Para o Sr. Quim, "reduzido" pode ser zero.],

//     [*RNF09*],
//     [Simplicidade: A interface deve utilizar botões com dimensão mínima de 44x44 pixels e texto em fonte Sans-Serif, tamanho 14px mínimo.],
//     [*Ambiguidade:* "Simplicidade visual" é uma opinião. Aqui transformamos em normas de design testáveis.],

//   ),
//   caption: [Refinamento de requisitos não funcionais]
// )

// === Novos Requisitos Adicionados para Eliminar Omissões

// Para atingir o intervalo solicitado e garantir que o sistema não tem lacunas funcionais, foram adicionados os seguintes requisitos:

// - *RF19 (Gestão de Perfis):* O sistema deve ter três níveis de acesso: Administrador (Sr. Quim), Técnico (Mister Zé) e Atleta.
// - *RF20 (Histórico de Presenças):* O sistema deve permitir a consulta de um relatório de percentagem de comparência por atleta nos últimos 30 dias.
// - *RF21 (Localização de Jogos):* O sistema deve permitir anexar um link do Google Maps ao local do jogo para facilitar a navegação dos motoristas das boleias.
// - *RNF10 (Capacidade):* O sistema deve suportar até 100 utilizadores registados e 30 acessos simultâneos sem degradação de performance.
// - *RNF11 (Idioma):* Toda a interface do sistema, mensagens de erro e notificações devem estar exclusivamente em Português de Portugal.
// - *RNF12 (Recuperação):* Em caso de falha no servidor, o sistema deve garantir que os dados de inscrições não tenham perdas superiores às últimas 24 horas (backup diário).

// === Conclusão da Revisão

// Ao remover termos vagos como "ajudar", "visual", "rápido" e "fácil", e substituí-los por métricas objetivas (pixels, segundos, níveis de acesso e campos obrigatórios), o projeto do *S.C. "Os Beirões"* passa de uma descrição informal para uma especificação de Engenharia de Software.

// O sistema torna-se assim mensurável e verificável: ou o botão possui 44px, ou não possui; ou o aviso surge 15 dias antes da expiração, ou não surge.

// \
// \
// Avaliando o output do agente, é do nosso entender que a resposta foi de encontro ao objetivo e deixou os requisitos menos ambíguos. Prosseguiremos com esta proposta do agente.

// == Requisitos funcionais e não funcionais

// Será agora feita uma descrição formal dos requisitos elacionados anteriormente, que irá distinguir
// entre requisitos de utilizador e requisitos de sistema. Para isso, propusemos o seguinte prompt agregado com a resposta do agente:

// #align(center)[
//   *Prompt*
// ]

// ```
// Deves agora descrever formalmente os requisitos funcionais e não funcionais elacionados.

// Deverás utilizar o formato de tabela onde descreves,

// - Requisito de utilizador

// - Fonte

// - Área do sistema

// - Requisitos do sistema

// - Relevância para a aplicação
// ```

// #align(center)[
//   *Output*
// ]

// === Requisitos Funcionais (RF)

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O Presidente deve ser capaz de gerir centralizadamente o cadastro e a situação legal dos atletas.],

//     [*Fonte*],
//     [Sr. Joaquim "Quim" Barrela (Entrevista Inicial)],

//     [*Área do sistema*],
//     [Gestão de Atletas],

//     [*Requisitos de sistema*],
//     [
//       + O sistema deve permitir a criação de um perfil de atleta com: Nome Completo, CC, Data de Nascimento e Telemóvel.
//       + O sistema deve permitir o upload de comprovativos (PDF/Imagem) de exames médicos e seguros.
//       + O sistema deve permitir a edição de dados de contacto pelo próprio atleta ou pelo administrador.
//     ],

//     [*Relevância para a aplicação*],
//     [Centraliza a informação que antes estava dispersa em papéis e Excel, garantindo uma base de dados fidedigna para inscrições.]
//   ),
//   caption: [Gestão de Atletas]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O Administrador deve ter um sistema de alerta visual para documentos prestes a expirar.],

//     [*Fonte*],
//     [Sr. Joaquim "Quim" Barrela (Entrevista Inicial)],

//     [*Área do sistema*],
//     [Controlo Documental],

//     [*Requisitos de sistema*],
//     [
//       + O sistema deve calcular automaticamente a validade restante dos documentos.
//       + Deve ser apresentado um ícone amarelo para documentos com menos de 15 dias de validade.
//       + Deve ser apresentado um ícone vermelho para documentos fora da validade.
//       + O sistema deve enviar uma notificação semanal ao Presidente com a lista de atletas em "estado vermelho".
//     ],

//     [*Relevância para a aplicação*],
//     [Previne multas da Associação de Futebol e garante a segurança jurídica dos atletas.]
//   ),
//   caption: [Controlo de validade documental]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O Treinador deve poder marcar eventos e gerir convocatórias.],

//     [*Fonte*],
//     [Mister Zé (Simulação de Entrevista)],

//     [*Área do sistema*],
//     [Planeamento e Operações],

//     [*Requisitos de sistema*],
//     [
//       + O sistema deve permitir criar treinos com data, hora de início/fim e campo.
//       + O sistema deve permitir criar convocatórias para jogos selecionando atletas da base de dados.
//       + O sistema deve impedir a seleção de atletas com documentos expirados.
//     ],

//     [*Relevância para a aplicação*],
//     [Substitui o uso do WhatsApp para planeamento, evitando perda de informação.]
//   ),
//   caption: [Planeamento de treinos e jogos]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [Os jogadores devem poder confirmar a disponibilidade e consultar detalhes dos eventos.],

//     [*Fonte*],
//     [Representante dos Jogadores],

//     [*Área do sistema*],
//     [Interface do Atleta],

//     [*Requisitos de sistema*],
//     [
//       + O sistema deve apresentar botões binários ("Vou" / "Não Vou").
//       + O sistema deve atualizar em tempo real a contagem de confirmações.
//       + O sistema deve disponibilizar link para Google Maps do campo de jogo.
//     ],

//     [*Relevância para a aplicação*],
//     [Permite ao treinador saber antecipadamente com quem pode contar.]
//   ),
//   caption: [Confirmação de presença em eventos]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O clube deve organizar transporte para jogos fora de forma colaborativa.],

//     [*Fonte*],
//     [Contexto Logístico / Voluntários],

//     [*Área do sistema*],
//     [Gestão de Boleias],

//     [*Requisitos de sistema*],
//     [
//       + O sistema deve permitir registar viaturas e lugares disponíveis.
//       + O atleta deve poder reservar um lugar numa viatura.
//       + O sistema deve gerar lista de passageiros por viatura.
//     ],

//     [*Relevância para a aplicação*],
//     [Resolve o problema logístico das boleias para jogos fora.]
//   ),
//   caption: [Gestão de transporte para jogos]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O Treinador deve poder registar e consultar a assiduidade aos treinos.],

//     [*Fonte*],
//     [Mister Zé],

//     [*Área do sistema*],
//     [Relatórios de Performance],

//     [*Requisitos de sistema*],
//     [
//       + O sistema deve apresentar lista rápida de presenças.
//       + O sistema deve gerar relatório mensal de comparência.
//     ],

//     [*Relevância para a aplicação*],
//     [Permite avaliar o compromisso dos atletas.]
//   ),
//   caption: [Controlo de assiduidade]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O sistema deve gerir níveis de acesso para proteger informação sensível.],

//     [*Fonte*],
//     [Equipa de Desenvolvimento],

//     [*Área do sistema*],
//     [Segurança e Perfis],

//     [*Requisitos de sistema*],
//     [
//       + Nível Administrador: acesso total.
//       + Nível Técnico: acesso a calendários e convocatórias.
//       + Nível Atleta: acesso ao perfil e calendário.
//     ],

//     [*Relevância para a aplicação*],
//     [Garante conformidade com RGPD.]
//   ),
//   caption: [Gestão de permissões e acessos]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O sistema deve permitir envio de alertas de emergência.],

//     [*Fonte*],
//     [Mister Zé],

//     [*Área do sistema*],
//     [Comunicação Crítica],

//     [*Requisitos de sistema*],
//     [
//       + O sistema deve possuir funcionalidade de "Notificação Flash".
//       + O sistema deve enviar notificação push para todos os atletas.
//     ],

//     [*Relevância para a aplicação*],
//     [Evita deslocações inúteis em cancelamentos de última hora.]
//   ),
//   caption: [Alertas de emergência]
// )

// === Requisitos Não Funcionais (RNF)

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O sistema deve ser utilizável por pessoas com pouca experiência tecnológica.],

//     [*Fonte*],
//     [Sr. Quim],

//     [*Área do sistema*],
//     [Usabilidade],

//     [*Requisitos de sistema*],
//     [
//       + Interface responsiva para smartphones.
//       + Confirmação de presença em no máximo 2 interações.
//       + Uso de ícones e cores para indicar estados.
//     ],

//     [*Relevância para a aplicação*],
//     [Facilita a adoção do sistema por utilizadores com baixa literacia digital.]
//   ),
//   caption: [Usabilidade da aplicação]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O sistema deve ter custo de manutenção nulo para o clube.],

//     [*Fonte*],
//     [Restrições Orçamentais],

//     [*Área do sistema*],
//     [Infraestrutura],

//     [*Requisitos de sistema*],
//     [
//       + Utilização de tecnologias open source.
//       + Alojamento em plataformas com free tier.
//       + Ausência de licenças pagas.
//     ],

//     [*Relevância para a aplicação*],
//     [Torna o projeto viável financeiramente.]
//   ),
//   caption: [Restrição de custo]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [O sistema deve ser resiliente a falhas de rede.],

//     [*Fonte*],
//     [Contexto Geográfico],

//     [*Área do sistema*],
//     [Fiabilidade],

//     [*Requisitos de sistema*],
//     [
//       + Backups diários automáticos.
//       + Tempo de resposta inferior a 1 segundo em redes 3G/4G.
//       + Guardar progresso local em caso de perda de ligação.
//     ],

//     [*Relevância para a aplicação*],
//     [Protege os dados críticos do clube.]
//   ),
//   caption: [Fiabilidade do sistema]
// )

// #figure(
//   table(
//     align:horizon,
//     columns: (30%, 70%),

//     [*Requisito de utilizador*],
//     [A aplicação deve respeitar idioma local e privacidade dos dados.],

//     [*Fonte*],
//     [Requisitos Legais],

//     [*Área do sistema*],
//     [Localização e Privacidade],

//     [*Requisitos de sistema*],
//     [
//       + Interface em Português de Portugal.
//       + Eliminação de dados sensíveis até 24h após remoção do perfil.
//     ],

//     [*Relevância para a aplicação*],
//     [Cumpre normas de proteção de dados.]
//   ),
//   caption: [Privacidade e localização]
// )

// Após uma análise, a equipa tomou a decisão de avançar o processo tomando o output proposto pelo agente.

#pagebreak()

== Especificação do software (SRS – IEEE 830/29148)

Prosseguindo o processo de para uma especificação dos requisitos de software, para implementar este ponto, propusemos o seguinte prompt ao agente, que produziu o seguinte output.


#align(center)[
  *Prompt*
]

```
Deves agora redigir formalmente, sobre a norma ISO 29148, a Especificação dos Requisitos de Software, baseando-te no total de 20 requisitos gerados.

Caso haja ambiguidades, deves basear-te no livro Software Engineering, de Ian Sommerville.
```

Este prompt adveio do requisito de gerar uma descrição formal, nos conformes da norma ISO 29148, proposto pelo IEEE, para seguindo também a obra recomendada da disciplina @sommerville2010software. Com isso, foi pedido que, após uma eliciação mais informal dos requisitos, estes fossem dispostos e enunciados segundo a norma.

Analisando o output, é percetível que o agente introduziu ambiguidades ao construir os requisitos
específicos, porque ignorou a estrutura que tinha feito, onde eram descriminados os requisitos funcionais e não funcionais, e eram compostos por múltiplos requisitos de sistema.

Dada essa falha, propusemos o seguinte prompt:

#align(center)[
  *Prompt*
]

```
Não está correto. Nos requisitos específicos, deves apenas organizar os requisitos já especificados, copiando apenas.
```

#align(center)[
  *Output*
]

=== Introdução

==== Propósito
O objetivo deste documento é definir as especificações funcionais e não funcionais para o sistema de gestão do Sport Clube "Os Beirões". O sistema visa substituir processos manuais e informais (papel, Excel disperso, WhatsApp) por uma solução centralizada que suporte a "carolice" da Vila de São Vicente da Beira de forma organizada.

==== Âmbito (Scope)
Conforme sugere Sommerville, o sistema é um sistema socio-técnico que deve integrar-se na rotina de utilizadores com baixa literacia digital. O foco reside na gestão de ativos (jogadores), operações desportivas (treinos/jogos) e logística comunitária (boleias), garantindo a sobrevivência da mística do clube através da eficiência digital.

=== Descrição Geral

==== Características dos Utilizadores
Aplicando o método de Sommerville de análise de stakeholders, a interface deve ser minimalista para atender ao Presidente (Sr. Quim), ao Treinador (Mister Zé) e aos Jogadores.

==== Restrições (Constraints)

Literacia Digital: Interface simplificada.

Orçamento: Custo de manutenção nulo (Cloud Free Tier).

=== Requisitos Específicos (Conforme ISO/IEC/IEEE 29148)

Nesta secção, os requisitos são apresentados conforme eliciados anteriormente, garantindo que são necessários e verificáveis.

==== Requisitos Funcionais (RF)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Presidente deve ser capaz de registar novos jogadores no sistema.],
[Fonte], [Sr. Quim (Entrevista - Problema dos dossiers poeirentos)],
[Área do sistema], [Gestão de Plantel],
[Requisitos de sistema], [
+ O sistema deve disponibilizar um formulário de inserção de dados.
+ O utilizador deve fornecer: Nome Completo, Data de Nascimento, Posição Preferencial e Contacto Telefónico.
+ O sistema deve validar se o campo "Nome" e "Contacto" estão preenchidos antes de guardar.
+ O sistema deve gerar um identificador único para o jogador após o sucesso da operação.
],
[Relevância para a aplicação], [Essencial para centralizar a informação que atualmente está dispersa em papéis e dossiers.]
),
caption: [RF01 - Registo de Jogadores]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Presidente deve poder consultar e editar os dados dos jogadores inscritos.],
[Fonte], [Sr. Quim (Contexto - Dados de idades e posições desatualizados)],
[Área do sistema], [Gestão de Plantel],
[Requisitos de sistema], [
+ O sistema deve listar todos os jogadores por ordem alfabética de nome.
+ O sistema deve permitir a alteração de qualquer campo (exceto ID único) de um jogador existente.
+ O sistema deve guardar a data da última atualização de cada ficha de jogador.
],
[Relevância para a aplicação], [Garante que a secretaria tenha dados fidedignos para as fichas de jogo de domingo.]
),
caption: [RF02 - Consulta e Atualização de Jogadores]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve poder criar eventos de treino no calendário.],
[Fonte], [Mister Zé (Entrevista - Incerteza no calendário)],
[Área do sistema], [Planeamento Desportivo],
[Requisitos de sistema], [
+ O sistema deve permitir inserir a data e a hora de início do treino.
+ O sistema deve permitir selecionar o local do treino (Campo Principal ou Sintético).
+ O sistema deve impedir a criação de treinos em baterias passadas.
],
[Relevância para a aplicação], [Combate a "névoa de incerteza" sobre as datas dos treinos que se perdem no WhatsApp.]
),
caption: [RF03 - Criação de Treinos]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve registar as presenças dos jogadores em cada treino.],
[Fonte], [Mister Zé (Contexto - Ausência de registo fidedigno de assiduidade)],
[Área do sistema], [Controlo de Rendimento],
[Requisitos de sistema], [
+ Para cada treino criado, o sistema deve apresentar a lista de todos os jogadores ativos.
+ O sistema deve permitir marcar cada jogador como "Presente" ou "Ausente" através de uma caixa de seleção.
+ O sistema deve permitir adicionar uma nota de texto curta (ex: "Lesionado") ao registo de presença.
],
[Relevância para a aplicação], [Permite ao treinador avaliar de forma justa a assiduidade e o compromisso dos atletas.]
),
caption: [RF04 - Registo de Presenças]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve criar convocatórias para jogos oficiais.],
[Fonte], [Mister Zé (Entrevista - "Exercício de adivinhação")],
[Área do sistema], [Operações de Jogo],
[Requisitos de sistema], [
+ O sistema deve permitir selecionar um Jogo previamente criado.
+ O utilizador deve selecionar os jogadores a convocar a partir da lista geral de inscritos.
+ O sistema deve enviar uma notificação interna aos jogadores selecionados.
],
[Relevância para a aplicação], [Formaliza o processo de convocatória, retirando-o do ruído das conversas paralelas.]
),
caption: [RF05 - Criação de Convocatória]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Jogador deve responder à convocatória (Confirmar/Recusar).],
[Fonte], [Atleta Tiago (Entrevista - Botão de Sim ou Não)],
[Área do sistema], [Operações de Jogo],
[Requisitos de sistema], [
+ O sistema deve apresentar ao jogador as opções "Vou" e "Não Vou" para cada convocatória pendente.
+ O sistema deve registar a resposta e a hora em que foi efetuada.
+ O sistema deve permitir que o jogador altere a resposta até 12 horas antes do jogo.
],
[Relevância para a aplicação], [Dá ao treinador a certeza de quem estará disponível para o jogo com antecedência.]
),
caption: [RF06 - Resposta à Convocatória]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Proprietário deve disponibilizar lugares na sua viatura para boleia.],
[Fonte], [Contexto (Caos de última hora nas viagens)],
[Área do sistema], [Logística de Transporte],
[Requisitos de sistema], [
+ O utilizador deve selecionar a sua viatura registada e associá-la a um Jogo específico.
+ O utilizador deve indicar o número de lugares disponíveis para transporte (excluindo o condutor).
+ O sistema deve apresentar a lista de lugares como "Vagos".
],
[Relevância para a aplicação], [Ponto central para resolver a desorganização das viagens para jogos fora.]
),
caption: [RF07 - Oferta de Boleia]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Jogador deve poder reservar um lugar numa viatura disponível.],
[Fonte], [Contexto (Jogadores que ficam "a pé" na praça da vila)],
[Área do sistema], [Logística de Transporte],
[Requisitos de sistema], [
+ O sistema deve listar todas as viaturas com lugares vagos para o jogo selecionado.
+ O jogador deve selecionar uma viatura para efetuar a reserva.
+ O sistema deve decrementar o número de lugares vagos da viatura após a reserva.
+ O sistema deve impedir reservas em viaturas com 0 lugares vagos.
],
[Relevância para a aplicação], [Garante que todos os jogadores tenham transporte confirmado antes da hora de partida.]
),
caption: [RF08 - Reserva de Lugar em Boleia]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Dirigente deve publicar comunicados oficiais para todos os membros.],
[Fonte], [Sr. Quim (Entrevista - Informação perdida no WhatsApp)],
[Área do sistema], [Comunicação Centralizada],
[Requisitos de sistema], [
+ O sistema deve disponibilizar um campo de título e um corpo de texto para o comunicado.
+ O sistema deve marcar o comunicado com a data de publicação e o nome do autor.
+ O sistema deve permitir anexar um ficheiro PDF (opcional).
],
[Relevância para a aplicação], [Cria um canal oficial de comunicação, eliminando o fosso entre direção e atletas.]
),
caption: [RF09 - Publicação de Comunicados]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [Todos os membros devem poder ler os comunicados publicados.],
[Fonte], [Sr. Quim (Entrevista - Informação perdida no WhatsApp)],
[Área do sistema], [Comunicação Centralizada],
[Requisitos de sistema], [
+ O sistema deve disponibilizar uma lista com paginação com os títulos, data e autor dos últimos 10 comunicados.
+ O sistema deve permitir que os utilizadores acedam às informações completas de cada comunicado.
],
[Relevância para a aplicação], [Cria um canal oficial de comunicação, eliminando o fosso entre direção e atletas.]
),
caption: [RF10 - Leitura de Comunicados]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [Todos os utilizadores devem autenticar-se para aceder ao sistema.],
[Fonte], [Contexto (Necessidade de centralização e segurança de dados)],
[Área do sistema], [Segurança e Acessos],
[Requisitos de sistema], [
+ O sistema deve solicitar o contacto telefónico e uma palavra-passe.
+ O sistema deve validar as credenciais contra a base de dados de utilizadores ativos.
+ O sistema deve redirecionar o utilizador para o seu perfil específico (Treinador, Jogador, Dirigente).
],
[Relevância para a aplicação], [Protege os dados sensíveis dos jogadores e garante que as operações são feitas pelos perfis corretos.]
),
caption: [RF11 - Autenticação]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Presidente deve poder remover utilizadores que já não pertençam ao clube.],
[Fonte], [Derivação Lógica (Limpeza de base de dados).],
[Área do sistema], [Gestão de Utilizadores],
[Requisitos de sistema], [
+ O sistema deve permitir ao administrador selecionar um utilizador e marcar a conta como "Inativa".
+ O sistema deve impedir que utilizadores removidos/inativos iniciem sessão.
+ O sistema deve manter os dados históricos associados ao utilizador para fins estatísticos, mas ocultá-lo das listas ativas.
],
[Relevância para a aplicação], [Evita que a base de dados fique desorganizada com membros que já abandonaram o clube.]
),
caption: [RF12 - Remoção de Utilizadores]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador e o Presidente devem ter acesso imediato ao contacto de urgência de cada jogador.],
[Fonte], [Contexto ("Contacto de urgência do novo guarda-redes está apenas gravado na memória volátil do Mister Zé").],
[Área do sistema], [Segurança e Saúde],
[Requisitos de sistema], [
+ O formulário de registo de jogador deve incluir obrigatoriamente um campo "Contacto de Emergência" (Nome e Telefone).
+ O sistema deve exibir um botão de "Chamada de Emergência" no perfil de cada jogador, visível apenas para a Direção e Treinador.
+ Ao clicar no botão, o telemóvel do utilizador deve iniciar automaticamente a chamada para o contacto registado.
],
[Relevância para a aplicação], [Garante que em caso de lesão a informação não dependa da memória de ninguém.]
),
caption: [RF13 - Gestão de Contactos de Emergência]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve poder cancelar ou alterar a hora de eventos (treinos/jogos) de forma rápida.],
[Fonte], [Contexto ("Alteração da hora de um treino devido à chuva... deixa jogadores à deriva").],
[Área do sistema], [Planeamento Desportivo],
[Requisitos de sistema], [
+ O sistema deve permitir editar a data, hora ou estado (Ativo/Cancelado) de qualquer evento criado.
+ Ao alterar ou cancelar um evento, o sistema deve marcar o evento visualmente no calendário com a etiqueta "CANCELADO" ou "ALTERADO".
+ O sistema deve gerar um alerta visual na página inicial do jogador para mudanças recentes.
],
[Relevância para a aplicação], [Evita que jogadores apareçam no campo à hora errada por falta de aviso centralizado.]
),
caption: [RF14 - Gestão de Alterações de Última Hora]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [Os Proprietários devem poder remover ou editar as suas viaturas e lugares disponíveis.],
[Fonte], [Contexto ("Tudo é gerido no momento... sem uma lista clara de lugares").],
[Área do sistema], [Logística de Transporte],
[Requisitos de sistema], [
+ O sistema deve permitir ao proprietário eliminar uma viatura registada.
+ O sistema deve permitir alterar o número de lugares disponíveis para uma viagem específica.
+ Se a remoção de lugares afetar reservas feitas, o sistema deve listar os jogadores afetados para intervenção.
],
[Relevância para a aplicação], [Garante que a lista de lugares disponíveis é real e flexível a imprevistos.]
),
caption: [RF15 - Gestão de Ativos de Transporte]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O Treinador deve poder registar o resultado final dos jogos oficiais.],
[Fonte], [Contexto ("A ausência de um registo fidedigno... impede qualquer avaliação do rendimento").],
[Área do sistema], [Operações de Jogo],
[Requisitos de sistema], [
+ O sistema deve disponibilizar campos numéricos para "Golos Marcados" e "Golos Sofridos" após o jogo.
+ O sistema deve permitir adicionar uma breve "Crónica do Jogo".
+ O sistema deve atualizar automaticamente o histórico de vitórias/derrotas.
],
[Relevância para a aplicação], [Transforma o sistema no verdadeiro "caderno do Quim", preservando a história desportiva.]
),
caption: [RF16 - Registo Histórico de Resultados]
)

==== Requisitos Não Funcionais (RNF)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O sistema deve ser extremamente fácil de usar por pessoas com pouca experiência digital.],
[Fonte], [Contexto (Baixa literacia digital dos utilizadores principais)],
[Área do sistema], [Usabilidade],
[Requisitos de sistema], [
+ A interface deve utilizar ícones grandes e texto com contraste elevado.
+ Ações principais não devem exigir mais de 3 toques no ecrã.
+ O sistema deve evitar jargão técnico, usando termos como "Ir ao Jogo".
],
[Relevância para a aplicação], [Crítico para a adoção; se for complexo, os utilizadores voltarão ao papel.]
),
caption: [RNF01 - Simplicidade de Interface]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O sistema deve funcionar em telemóveis antigos e com pouca internet.],
[Fonte], [Contexto (Foco na mobilidade e orçamento inexistente)],
[Área do sistema], [Desempenho],
[Requisitos de sistema], [
+ O tamanho total da página inicial não deve exceder 2MB.
+ Carregamento da lista de convocatórias em menos de 3 segundos em redes 3G.
+ Responsividade para ecrãs pequenos (mínimo 320px).
],
[Relevância para a aplicação], [Permite consulta em campo ou na praça da vila.]
),
caption: [RNF02 - Otimização Móvel]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [Os dados dos jogadores devem estar protegidos.],
[Fonte], [Engenharia de Software (Segurança/Privacidade)],
[Área do sistema], [Segurança de Dados],
[Requisitos de sistema], [
+ Palavras-passe armazenadas utilizando algoritmos de cifra seguros.
+ Acesso a números de telefone restrito a Perfis de Direção e Treinador.
],
[Relevância para a aplicação], [Garante conformidade ética e proteção de dados pessoais.]
),
caption: [RNF03 - Proteção de Dados]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [O custo de manutenção do sistema deve ser nulo ou residual.],
[Fonte], [Contexto (Orçamento inexistente do clube)],
[Área do sistema], [Arquitetura],
[Requisitos de sistema], [
+ Alojamento em serviços de "Free Tier".
+ Utilização de base de dados sem custos para volumes inferiores a 1GB.
],
[Relevância para a aplicação], [Inviabiliza o projeto se gerar despesa fixa ao Sr. Quim.]
),
caption: [RNF04 - Eficiência de Custos]
)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[Requisito de utilizador], [A informação sobre as boleias deve estar sempre atualizada em tempo real.],
[Fonte], [Contexto (Evitar falhas logísticas)],
[Área do sistema], [Confiabilidade],
[Requisitos de sistema], [
+ Atualização imediata da contagem global de lugares após reserva.
+ Controlo de concorrência para evitar reservas duplicadas no último lugar.
],
[Relevância para a aplicação], [Evita falhas graves no momento da partida para os jogos.]
),
caption: [RNF05 - Integridade Logística]
)

*Aprovação*\
*Responsável Técnico*: Equipa de Desenvolvimento

*Aprovação do Cliente*: Sr. Joaquim "Quim" Barrela (Presidente S.C. Os Beirões)

Analisando a segunda iteração do agente, a equipa entendeu que o output reflete os requisitos
esperados, mantendo uma concordância com o contexto até agora descrito e com base nas entrevistas.

Optamos então por prosseguir com esta eliciação de requisitos.

#pagebreak()

#include "use_cases_v2.typ"
