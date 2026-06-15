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
digital, deixando jogadores e pais à deriva. Mas o problema atinge o seu auge logístico nos fins de 
semana de jogos fora, nas estradas sinuosas da Beira. O clube não tem autocarro próprio, dependendo 
inteiramente da boa vontade dos dirigentes e dos pais dos jogadores mais jovens. O processo de organizar 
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


== Definição do domínio do sistema

#figure(
  image("../images/modelo_domínio.png"),
  caption: [Modelo de domínio]
)

O modelo de domínio não foi gerado pelo agente, dado que o software utilizado não permite o input do 
mesmo, nem alteração dos ficheiros, pois os ficheiros estão em formato binário.

Apresentando um domínio para o problema, optamos por representar um clube pequeno, provinciano, onde apenas existe um campo, onde os jogadores treinam para jogos no campo ou fora.

Teremos então que existe as seguintes entidades do problema:

Existem *treinos*, aos quais os *jogadores* devem indicar a *presença*\/ausência, sendo que estes são criados pelo *treinador*.

O treinador cria, ainda, *convocatórias* para os *jogos*, às quais o jogador respetivo deve 
apresentar uma *resposta*. 

Os jogos acontecem numa *data*, possuindo, ou não caso o jogo não se tenha terminado ainda, o
*resultado* do mesmo.

O clube terá *sócios*, para os quais o treinador e o *presidente* poderão escrever comunicados, sendo que os sócios as poderão ler.

Relacionado aos transportes, os jogadores, o presidente e o/os treinadores podem ser *proprietários* de
*viaturas*, que possuem uma quantidade de *lugares* disponíveis para servirem de boleia.


Este modelo de domínio adveio da intuição sobre o funcionamento de um clube/associação desportiva, 
dirigida por um apaixonado do desporto.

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

+ Stakeholders Internos (Operacionais e de Gestão)
  Sr. Joaquim "Quim" Barrela (Presidente/Dono): É o principal patrocinador do projeto. O seu interesse é
  centralizar a informação ("ordem e modernidade") para garantir que o clube sobreviva e funcione sem a 
  sua intervenção constante em detalhes logísticos.

  - *Mister Zé (Treinador)*: É o utilizador principal para as decisões técnicas. Atualmente, depende da sua memória e do WhatsApp. O seu interesse é saber com quem pode contar para treinos e jogos de forma fiável.
  
  - *Jogadores (Atletas)*: São os utilizadores finais que consomem a informação de calendários, convocatórias e logística de transporte. São afetados diretamente pela melhoria da comunicação e pela organização das boleias.
  
  - *Equipa de Secretaria/Administrativa (Mesmo que informal)*: Qualquer pessoa que ajude o Sr. Quim com as fichas de papel ou ficheiros Excel. Estes stakeholders serão afetados pela transição do papel/digital disperso para um sistema único.

+ Stakeholders Externos
  - *Pais e Encarregados de Educação*: No caso dos jogadores mais jovens, são peças fundamentais na
    logística. São eles que muitas vezes fornecem o transporte (as "boleias") e precisam de receber 
    informações claras sobre horários e locais.
  
  - *Dirigentes e Voluntários*: Outros entusiastas que, tal como o Sr. Quim, ajudam na logística de 
    transporte e organização de eventos d'Os Beirões.
  
  - *Associação de Futebol Local/Regional*: Entidade reguladora que define prazos de inscrição e calendários oficiais. O sistema deve garantir que o clube cumpre as normas desta entidade.

+ Stakeholders do Processo de Desenvolvimento
  - *Equipa de Desenvolvimento de Software (Nós)*: Responsáveis por transformar os problemas descritos 
    (caos logístico e de informação) numa solução técnica que respeite as restrições de baixa literacia
    digital e custo reduzido.

Analisando o output do agente, entendemos que devemos retirar os pais e encarregados de educação como
stackeholders do projeto devido ao facto de não se encaixarem no contexto de um clube desportivo sénior,
onde apenas jogam indivíduos maiores de idade. Com essa alteração ao output temos os seguintes stake

#pagebreak()

+ Stakeholders Internos (Operacionais e de Gestão)

  - *Sr. Joaquim "Quim" Barrela (Presidente/Dono)*: É o principal patrocinador do projeto. O seu 
    interesse é centralizar a informação ("ordem e modernidade") para garantir que o clube sobreviva e
    funcione sem a sua intervenção constante em detalhes logísticos.

  - *Mister Zé (Treinador)*: É o utilizador principal para as decisões técnicas. Atualmente, depende da sua memória e do WhatsApp. O seu interesse é saber com quem pode contar para treinos e jogos de forma fiável.
  
  - *Jogadores (Atletas)*: São os utilizadores finais que consomem a informação de calendários, convocatórias e logística de transporte. São afetados diretamente pela melhoria da comunicação e pela organização das boleias.
  
  - *Equipa de Secretaria/Administrativa (Mesmo que informal)*: Qualquer pessoa que ajude o Sr. Quim com as fichas de papel ou ficheiros Excel. Estes stakeholders serão afetados pela transição do papel/digital disperso para um sistema único.

+ Stakeholders Externos
  
  - *Dirigentes e Voluntários*: Outros entusiastas que, tal como o Sr. Quim, ajudam na logística de 
    transporte e organização de eventos d'Os Beirões.
  
  - *Associação de Futebol Local/Regional*: Entidade reguladora que define prazos de inscrição e calendários oficiais. O sistema deve garantir que o clube cumpre as normas desta entidade.

+ Stakeholders do Processo de Desenvolvimento
  - *Equipa de Desenvolvimento de Software (Nós)*: Responsáveis por transformar os problemas descritos 
    (caos logístico e de informação) numa solução técnica que respeite as restrições de baixa literacia
    digital e custo reduzido.

Analisando o output do agente, detetamos a adição da entidade de Dirigentes e
Voluntários, que não se enquadrará no contexto, optando por remover, ficando
apenas com os stackeholders restantes. 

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

Os stakeholders identificados são cruciais para a definição das *User Stories*, que no contexto da Engenharia de Software de Ian Sommerville, servem para capturar requisitos de forma centrada no utilizador e no seu cenário de uso.

As User Stories abaixo ilustram os problemas críticos do *Sport Clube "Os Beirões"*, focando-se na transição do caos atual para um sistema organizado.

---

=== Gestão de Atletas e Inscrições

*Contexto:* O Sr. Quim e a secretaria lidam com papelada dispersa e incerteza sobre a legalidade dos jogadores.

*User Story (Sr. Quim - Presidente):*
"Como Presidente do clube, quero ter uma lista digital centralizada e atualizada de todos os atletas, para que eu possa confirmar instantaneamente quem está com a inscrição regularizada na Associação de Futebol sem ter de procurar em dossiers de papel." 




*User Story (Equipa de Secretaria):*
"Como administrativo, quero ser notificado quando a validade de um exame médico ou de uma inscrição estiver prestes a expirar, para evitar que o clube sofra multas ou que o Mister convoque um jogador não autorizado." 





=== Planeamento e Calendário

*Contexto:* O Mister Zé e os jogadores dependem de mensagens de WhatsApp que se perdem, gerando faltas e atrasos.

*User Story (Mister Zé - Treinador):*
"Como treinador, quero publicar o calendário oficial de treinos e jogos no sistema, para que os jogadores não aleguem desconhecimento das datas e eu possa planear a tática com base em quem realmente estará presente." 




*User Story (Jogadores):*
"Como atleta, quero consultar o horário e o local do próximo jogo diretamente no meu telemóvel, para não ter de navegar em dezenas de mensagens de grupo para encontrar a informação correta." 





=== Convocatórias e Assiduidade

*Contexto:* Convocatórias informais resultam em incerteza sobre o número de jogadores disponíveis no dia do jogo.

*User Story (Mister Zé - Treinador):*
"Como treinador, quero que os jogadores confirmem a sua disponibilidade para o jogo de domingo através do sistema, para que eu saiba com antecedência se preciso de chamar reforços das camadas jovens." 




*User Story (Mister Zé - Treinador):*
"Como treinador, quero registar a presença nos treinos de forma rápida no balneário, para ter um histórico que me ajude a justificar as minhas opções táticas perante o Sr. Quim e os jogadores." 





=== Logística de Transportes ("O Caos das Boleias")

*Contexto:* A dependência de carros particulares de pais e dirigentes sem coordenação prévia.

*User Story (Dirigentes e Voluntários):*
"Como voluntário, quero registar no sistema quantos lugares tenho disponíveis no meu carro para o jogo fora, para que a organização das boleias seja feita de forma equilibrada e nenhum jogador fique sem transporte na vila." 


*User Story (Jogadores):*
"Como atleta, quero saber em que carro vou viajar e a que horas é a partida, para evitar a ansiedade de última hora de não saber se tenho lugar assegurado para a deslocação." 


=== Obervações Técnicas (Reflexão de Sommerville)

Seguindo as diretrizes de Sommerville para projetos com *baixa literacia digital* e *custo reduzido*:


+ *Simplicidade:* As User Stories focam-se em ações diretas (consultar, confirmar, registar) que podem ser implementadas com interfaces móveis simples (SaaS ou Web-based).
 
+ *Validação:* Estas histórias permitem criar critérios de aceitação claros, garantindo que o sistema resolve o problema da "informação na cabeça do treinador".

Analisando o output, entendemos que deveríamos ter proibido o agente de tecer comentários, pois as 
observações não eram pretendidas, apesar de reconhecermos que trazem uma outra abordagem e reflexão
correta de detalhes do problema. Isto leva-nos a aceitar o output do agente.

== Simulação de entrevistas com stakeholders

Para possuirmos uma base melhor de eliciação de requisitos, simulamos agora entrevistas com os 
stakeholders, no formato de pergunta pré-definida. Para isso, utilizamos o seguinte prompt:

#align(center)[
  *Prompt*
]

```
Necessitamos agora de simular entrevistas com os stakeholders selecionados. 
As entrevistas seguem as recomendações do livro, e tudo o que iremos fazer adiante.
Estas devem ser no formato de pergunta pré definida, e devem tornar mais fácil a eliciação de requisitos do sistema.
```

#align(center)[
  *Output*
]

Para conduzir as entrevistas de eliciação de requisitos para o sistema do *Sport Clube "Os Beirões"*, utilizaremos a abordagem recomendada por Ian Sommerville. De acordo com o autor, as entrevistas podem ser *fechadas* (com perguntas pré-definidas) ou *abertas* (exploratórias), sendo que o ideal é um equilíbrio que permita aos stakeholders expressar as suas necessidades reais e limitações do domínio.

Seguem os guiões de entrevista estruturados para os principais stakeholders internos:

=== 1. Entrevista com o Sr. Joaquim "Quim" Barrela (Presidente)

*Objetivo:* Identificar requisitos de gestão, conformidade e visão estratégica.

*Pergunta 1 (Gestão de Dados):* "Atualmente, qual é a informação mínima que considera crítica ter sempre à mão sobre um jogador para garantir que ele pode entrar em campo no domingo?"

*Pergunta 2 (Conformidade):* "Como é que o sistema o deve avisar sobre o fim da validade de exames médicos ou seguros para evitar multas da Associação de Futebol?".

*Pergunta 3 (Restrições):* "Considerando que o orçamento é limitado, quais são as três funcionalidades sem as quais o clube não pode passar na primeira versão do sistema?".

*Pergunta 4 (Usabilidade):* "Como prefere receber resumos de gestão: através de um painel visual simples ou de um relatório em texto enviado periodicamente?".



=== 2. Entrevista com o Mister Zé (Treinador)

*Objetivo:* Elicitar requisitos operacionais de treino, jogo e comunicação tática.

*Pergunta 1 (Operação):* "Descreva o processo ideal desde que escolhe os convocados até eles confirmarem 
a presença. O que falha hoje no WhatsApp?".


 
*Pergunta 2 (Assiduidade):* "No final de um treino, que dados gostaria de registar rapidamente no 
telemóvel para avaliar o compromisso dos atletas?".


 
*Pergunta 3 (Urgências):* "Se um treino for cancelado devido ao estado do relvado ou chuva forte, como é 
que o sistema deve garantir que todos os jogadores recebem o alerta em tempo útil?".


*Pergunta 4 (Convocatórias):* "Gostaria que o sistema sugerisse automaticamente convocados com base na 
assiduidade aos treinos da semana?"

=== 3. Entrevista com Representante dos Jogadores/Atletas

*Objetivo:* Entender a experiência do utilizador final e logística.

*Pergunta 1 (Comunicação):* "Qual é o maior obstáculo que encontras para saber onde e a que horas é o 
próximo jogo?".


*Pergunta 2 (Boleias):* "Como é que o sistema poderia ajudar-te a saber em que carro vais viajar e quem 
é o teu motorista num jogo fora?".


*Pergunta 3 (Confirmação):* "Seria útil ter um botão de 'Sim/Não' direto no telemóvel para confirmar a 
tua presença no próximo treino mal o Mister o marque?".


*Pergunta 4 (Dados Pessoais):* "Sentir-te-ias confortável em atualizar os teus próprios contactos e 
dados de morada diretamente no sistema?".


=== Recomendações de Sommerville para estas Entrevistas:

1. 
*Evitar Jargão Técnico:* Como os stakeholders têm baixa literacia digital, as perguntas focam-se em *problemas do negócio* e não em bases de dados ou servidores.


2. 
*Entendimento do Domínio:* Estas perguntas visam retirar a informação da "cabeça do treinador" para modelos de dados formais (ex: calendários, listas de presença).


3. 
*Prototipagem:* Sommerville sugere que estas respostas sejam usadas para criar *mock-ups em papel* (protótipos de baixa fidelidade) para mostrar ao Sr. Quim antes de qualquer código ser escrito.


É percetível que ainda especificamos pouco os prompts para o agente, o que levou a que não fosse 
executado o que pretendíamos, sendo necessário passar outro prompt.

#align(center)[
  *Prompt*
]

```
Não especificamos o que pretendíamos de forma clara. No entanto, aproveitando a resposta, deves agora simular as respostas às perguntas prévias. Deves considerar que apenas adultos jogam no clube. Não deves fazer perguntas sobre o que pretendo a seguir.
```

#align(center)[
  *Output*
]

Com base nas orientações de *Ian Sommerville* sobre a eliciação de requisitos (especialmente no que toca à compreensão do domínio e às restrições operacionais), apresento a simulação das respostas às entrevistas. Estas respostas refletem a realidade de um clube de província com jogadores adultos e as dificuldades logísticas já descritas.

===  Respostas do Sr. Joaquim "Quim" Barrela (Presidente)

*Resposta 1 (Gestão de Dados):* "Para mim, o fundamental é o Cartão de Cidadão e saber se o seguro desportivo está pago. Já 
tivemos chatices com a Associação porque um rapaz foi a jogo e o seguro tinha expirado há dois dias. Se eu tiver o nome, o 
número de inscrição e a data de validade do seguro num sítio onde não se perca o papel, já durmo melhor."

*Resposta 2 (Conformidade):* "O sistema devia ter uma espécie de 'semáforo'. Se estiver verde, o jogador pode jogar. Se 
estiver amarelo, faltam dias para o exame médico acabar. Se estiver vermelho, o Mister nem o devia ver na lista para o jogo. 
Um aviso no meu telemóvel uma semana antes de expirar seria o ideal."

*Resposta 3 (Restrições):* "Não temos dinheiro para grandes servidores. Tem de ser algo que corra no telemóvel ou num 
computador velho que temos na sede. E tem de ser simples; se tiver muitos menus, eu e o Mister Zé perdemo-nos logo."

*Resposta 4 (Usabilidade):* "Prefiro um painel simples, tipo um quadro de avisos digital. Entro e vejo logo: '3 inscrições a 
expirar' ou '20 jogadores confirmados para domingo'. Não quero ler relatórios compridos."

===  Respostas do Mister Zé (Treinador)

*Resposta 1 (Operação):* "O WhatsApp é uma desgraça. Eu ponho a convocatória e eles começam a mandar 'emojis' e piadas por 
cima. No fim do dia, tenho de andar a fazer 'scroll' infinito para contar quem disse que vinha. O ideal era eu carregar num 
botão para convocar e eles carregarem noutro para confirmar, sem conversas pelo meio."

*Resposta 2 (Assiduidade):* "Gostaria de marcar a falta ou a presença em 30 segundos enquanto eles se vestem. Só o nome do 
jogador e um 'check'. No fim do mês, queria ver quem falhou mais treinos para decidir quem senta no banco."

*Resposta 3 (Urgências):* "O alerta tem de ser direto. Se o campo alagar, eu mudo a hora no sistema e o sistema envia logo 
um aviso 'push' ou uma mensagem automática para todos. Já aconteceu malta vir de aldeias vizinhas e dar com o portão 
fechado."

*Resposta 4 (Convocatórias):* "Ajudava, mas a decisão final é minha. O sistema pode sugerir os que treinaram mais, mas eu 
preciso de poder editar a lista final manualmente."

===  Respostas do Representante dos Jogadores (Atleta Adulto)

*Resposta 1 (Comunicação):* "O maior problema é que às vezes as mudanças de hora são decididas na sede e só chegam ao grupo 
de WhatsApp horas depois. Ficamos na dúvida se a mensagem que lemos é a última ou se já houve outra. Ter um sítio 'oficial' 
para consultar o calendário era mel."

*Resposta 2 (Boleias):* "Como somos todos adultos, cada um desenrasca-se, mas é sempre uma confusão. O ideal era saber: 'O 
carro do Sr. António tem 2 lugares vagos e sai da praça às 14h00'. Eu marcava o meu lugar lá e o Sr. António já não tinha de 
esperar por quem não vem."

*Resposta 3 (Confirmação):* "Sim, muito mais fácil. Receber a notificação e clicar 'Vou' ou 'Não Vou'. Evita ter de escrever 
no grupo e estar a ler as 50 mensagens dos outros colegas."

*Resposta 4 (Dados Pessoais):* "Claro. Se eu mudar de número de telemóvel ou de morada, prefiro ir lá e mudar eu mesmo do 
que estar a pedir ao Sr. Quim para atualizar o Excel dele, que ele nunca atualiza."

=== Análise de Requisitos (Derivada das Entrevistas)

Seguindo a lógica de Sommerville, estas respostas permitem-nos identificar requisitos funcionais claros:

+ *Gestão de Estado de Inscrição:* O sistema deve validar datas de exames médicos e seguros (Requisito de Sistema).
+ *Mecanismo de Confirmação Binária:* Interface simples para jogadores confirmarem presença em eventos (User Requirement).
+ *Gestão de Inventário de Lugares (Boleias):* Registo de viaturas e ocupação de lugares para deslocações (Logística).
+ *Notificações Críticas:* Sistema de alertas para alterações de última hora (Comunicação).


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

Com base no livro @sommerville2010software  de Ian Sommerville, o processo de
*elicitação de requisitos* deve transformar as necessidades recolhidas nas
entrevistas e no contexto organizacional em especificações formais.

Seguindo a taxonomia de Sommerville, os requisitos são divididos em
*Funcionais (RF)* — o que o sistema deve fazer — e *Não Funcionais (RNF)* —
propriedades e restrições do sistema.

A prioridade é definida como:

- *Alta*: crítico para o funcionamento do sistema
- *Média*: importante, mas não impeditivo
- *Baixa*: desejável


== Requisitos Funcionais (RF)

#figure(
  
  table(
    columns: (auto, 4fr, 3fr, auto),
    align: (left, left, left, center),
  
    table.header(
      [*ID*],
      [*Descrição do Requisito*],
      [*Origem / Justificação*],
      [*Prioridade*]
    ),
  
    [RF01], [O sistema deve permitir o registo de atletas com nome, data de nascimento e CC.], [*Sr. Quim:* Necessidade de centralizar o "caderno" físico.], [Alta],
    [RF02], [O sistema deve armazenar a data de validade do exame médico de cada atleta.], [*Sr. Quim:* Evitar multas da Associação.], [Alta],
    [RF03], [O sistema deve armazenar o estado do seguro desportivo de cada atleta.], [*Sr. Quim:* Garantir legalidade em jogo.], [Alta],
    [RF04], [O sistema deve emitir alertas visuais (cores) para documentos a expirar (15 dias antes).], [*Sr. Quim:* Necessidade de um "semáforo" de controlo.], [Alta],
    [RF05], [O sistema deve permitir ao Mister Zé criar eventos de treino com data, hora e local.], [*Mister Zé:* Substituir o caos do WhatsApp.], [Alta],
    [RF06], [O sistema deve permitir ao Mister Zé criar convocatórias para jogos oficiais.], [*Mister Zé:* Formalizar quem deve comparecer ao jogo.], [Alta],
    [RF07], [O atleta deve poder confirmar ou declinar a presença num jogo/treino via sistema.], [*Jogadores:* Evitar o "scroll" infinito no WhatsApp.], [Alta],
    [RF08], [O sistema deve listar em tempo real quem confirmou presença no próximo evento.], [*Mister Zé:* Saber com quem conta antes do apito inicial.], [Alta],
    [RF09], [O sistema deve permitir registar a assiduidade (presenças) após cada treino.], [*Mister Zé:* Avaliar o compromisso dos atletas para decisões táticas.], [Média],
    [RF10], [O sistema deve permitir o registo de viaturas de voluntários com o número de lugares.], [*Contexto/Logística:* Resolver o "Caos das Boleias".], [Alta],
    [RF11], [O atleta deve poder reservar um lugar numa viatura disponível para jogos fora.], [*Jogadores:* Garantir que ninguém "fica a pé na praça".], [Alta],
    [RF12], [O sistema deve gerar uma lista de passageiros por viatura para o coordenador.], [*Dirigentes:* Organização logística da viagem.], [Média],
    [RF13], [O sistema deve permitir o envio de notificações de emergência (ex: treino cancelado).], [*Mister Zé:* Comunicar alterações de última hora eficientemente.], [Alta],
    [RF14], [O atleta deve poder atualizar o seu próprio contacto telefónico e morada.], [*Jogadores:* Descentralizar a manutenção de dados básicos.], [Média],
    [RF15], [O sistema deve impedir a convocatória de atletas com "estado vermelho" (docs fora da validade).], [*Sr. Quim:* Bloqueio de segurança contra erros humanos.], [Média],
    [RF16], [O sistema deve apresentar um painel (Dashboard) de resumo na página inicial.], [*Sr. Quim:* Visualização rápida de métricas de gestão.], [Baixa],
    [RF17], [O sistema deve permitir filtrar atletas por posição (ex: Defesa, Avançado).], [*Mister Zé:* Facilitar a escolha de convocados.], [Baixa],
    [RF18], [O sistema deve permitir exportar a lista de convocados em formato PDF.], [*Secretaria:* Necessidade de imprimir para afixar ou entregar ao delegado.], [Média],
  ),
  caption: [Requisitos funcionais do sistema]
)
#figure(
  
  table(
    columns: (auto, 4fr, 3fr, auto),
    align: (left, left, left, center),

    table.header(
      [*ID*],
      [*Descrição do Requisito*],
      [*Origem / Justificação*],
      [*Prioridade*]
    ),

    [RNF01], [Usabilidade: O sistema deve ter no máximo 3 cliques para as funções principais.], [*Restrição:* Baixa literacia digital dos utilizadores (Quim/Zé).], [Alta],
    [RNF02], [Disponibilidade: O sistema deve estar acessível 24/7 via web/mobile.], [*Contexto:* Decisões de última hora e consultas em campo.], [Alta],
    [RNF03], [Portabilidade: A interface deve ser Responsive (adaptável a smartphones).], [*Restrição:* Uso intensivo no balneário e no campo.], [Alta],
    [RNF04], [Segurança: O acesso deve ser protegido por autenticação (username/password).], [*Legal:* Proteção de dados pessoais (RGPD).], [Alta],
    [RNF05], [Desempenho: O tempo de resposta para confirmação de presença deve ser < 2 seg.], [*Jogadores:* Rapidez de uso para evitar o regresso ao WhatsApp.], [Média],
    [RNF06], [Custo: O sistema deve ser alojado em infraestrutura de baixo custo (ex: Free Tier).], [*Restrição:* Orçamento quase nulo do clube.], [Alta],
    [RNF07], [Fiabilidade: O sistema não deve perder dados em caso de falha de ligação súbita.], [*Contexto:* Redes móveis instáveis em zonas de província.], [Média],
    [RNF08], [Privacidade: Jogadores não devem ver os dados sensíveis (CC/Morada) de outros.], [*Ética/Legal:* Divisão de papéis (Admin vs Utilizador).], [Alta],
    [RNF09], [Simplicidade Visual: Uso de ícones claros e cores contrastantes para o "semáforo".], [*Sr. Quim:* Preferência por painéis visuais simples.], [Média],

  ),
  caption: [Requisitos não funcionais do sistema]
)

Após analisar o output do agente, optamos por tomar como base para prosseguir, dado que iremos agora refinar os requisitos, apesar de entendermos que deverá ser necessário poucos ajustes.

== Refinamento de requisitos ambíguos

Como entendemos que alguns requisitos propostos possuiriam ambiguidades, que levariam a múltiplas
interpretações em estágios mais avançados do desenvolvimento, e como pretendemos não ter de alterar
requisitos posteriormente, para não atrasar o processo, propusemos o seguinte prompt ao agente

#align(center)[
  *Prompt*
]

```
Dada a possibilidade da existência dos requisitos propostos estarem possuírem ambiguidades, deverás agora examinar cada um dos requisitos, retirando-lhes ambiguidades que possam ter impacto posteriormente no desenvolvimento, através de adição, remoção ou edição daqueles que entendas que sejam ambíguos, justificando o porque da mesma ambiguidade.
```
#pagebreak()

#align(center)[
  *Output*
]

=== Refinamento de Requisitos Funcionais (RF)

#figure(

  table(
    columns: (auto, 4fr, 4fr),
    align: (left, left, left),

    table.header(
      [*ID*],
      [*Requisito Refinado (Sem Ambiguidade)*],
      [*Justificação da Ambiguidade Original*],
    ),

    [*RF01*],
    [O sistema deve permitir o registo de atletas contendo obrigatoriamente: Nome Completo, Data de Nascimento, Número do Cartão de Cidadão e Número de Telemóvel.],
    [*Ambiguidade:* "Informação básica" ou "registo" é vago. Sem definir campos obrigatórios, a base de dados pode ficar incompleta.],

    [*RF02*],
    [O sistema deve permitir o upload de uma imagem ou PDF do exame médico e o registo da sua data de validade.],
    [*Ambiguidade:* "Armazenar data" não esclarecia se era apenas o texto ou prova documental.],

    [*RF04*],
    [O sistema deve apresentar na página inicial um ícone vermelho para atletas com documentos expirados e amarelo para documentos a expirar em 15 dias ou menos.],
    [*Ambiguidade:* "Alerta visual" é subjetivo. Precisamos definir a localização (Dashboard) e a regra exata (15 dias).],

    [*RF05*],
    [O sistema deve permitir ao Mister Zé criar treinos, definindo Data, Hora de Início, Hora de Fim e Campo (Principal ou Secundário).],
    [*Ambiguidade:* "Local" e "Hora" podiam ser interpretados apenas como texto livre; campos fixos ajudam na filtragem.],

    [*RF07*],
    [O atleta deve selecionar as opções "Vou" ou "Não Vou" numa lista de convocatória ativa, alterando o seu estado instantaneamente no painel do treinador.],
    [*Ambiguidade:* "Confirmar via sistema" não descrevia o mecanismo. Podia ser um chat ou um botão.],

    [*RF10*],
    [O sistema deve permitir que Dirigentes e Jogadores registem uma viatura, indicando a Marca/Modelo e o número de lugares disponíveis para boleia (excluindo o condutor).],
    [*Ambiguidade:* "Registo de viaturas" não especificava quem podia registar nem se os lugares incluíam o motorista.],

    [*RF11*],
    [O sistema deve permitir ao atleta reservar um lugar vago numa viatura, diminuindo automaticamente a contagem de lugares disponíveis dessa viatura.],
    [*Ambiguidade:* "Poder reservar" era vago quanto ao impacto no sistema (contagem de lugares).],

    [*RF13*],
    [O sistema deve permitir ao Mister Zé enviar uma notificação do tipo Push e aviso interno no sistema para todos os atletas em caso de cancelamento de evento.],
    [*Ambiguidade:* "Envio de notificações" não definia o canal (SMS, Email, App?). Optou-se por Push por ser custo zero.],

    [*RF15*],
    [O sistema deve impedir tecnicamente que um atleta com exame médico ou seguro expirado apareça na lista de seleção para convocatórias de jogos.],
    [*Ambiguidade:* "Estado vermelho" era uma metáfora visual; aqui define-se uma regra de negócio impeditiva.],

    [*RF18*],
    [O sistema deve gerar um ficheiro PDF formatado com a lista de nomes e números de CC dos convocados, pronto para impressão.],
    [*Ambiguidade:* "Exportar" podia significar um ficheiro de dados bruto (CSV) ou um documento visual.],

  ),
  caption: [Refinamento de requisitos funcionais]
)

=== Refinamento de Requisitos Não Funcionais (RNF)

#figure(

  table(
    columns: (auto, 4fr, 4fr),
    align: (left, left, left),

    table.header(
      [*ID*],
      [*Requisito Refinado (Sem Ambiguidade)*],
      [*Justificação da Ambiguidade Original*],
    ),

    [*RNF01*],
    [Usabilidade: A partir do ecrã principal, as funções de "Confirmar Presença" e "Ver Próximo Jogo" não devem exigir mais de 2 interações (toques/cliques).],
    [*Ambiguidade:* "3 cliques" sem um ponto de partida definido é impossível de testar.],

    [*RNF04*],
    [Segurança: O sistema deve exigir autenticação por PIN de 4 dígitos ou password, garantindo que um jogador não possa editar dados de outro.],
    [*Ambiguidade:* "Protegido por autenticação" é vago. O PIN é mais adequado à baixa literacia digital do Sr. Quim.],

    [*RNF05*],
    [Desempenho: Após o clique em "Confirmar", a base de dados deve ser atualizada e o feedback visual de sucesso deve surgir em menos de 1 segundo em rede 4G.],
    [*Ambiguidade:* "< 2 seg" sem especificar as condições de rede é uma métrica incompleta.],

    [*RNF06*],
    [Custo: O sistema deve ser desenvolvido utilizando tecnologias Open Source e alojamento em Free Tier (custo mensal zero para o clube).],
    [*Ambiguidade:* "Custo reduzido" é relativo. Para o Sr. Quim, "reduzido" pode ser zero.],

    [*RNF09*],
    [Simplicidade: A interface deve utilizar botões com dimensão mínima de 44x44 pixels e texto em fonte Sans-Serif, tamanho 14px mínimo.],
    [*Ambiguidade:* "Simplicidade visual" é uma opinião. Aqui transformamos em normas de design testáveis.],

  ),
  caption: [Refinamento de requisitos não funcionais]
)

=== Novos Requisitos Adicionados para Eliminar Omissões

Para atingir o intervalo solicitado e garantir que o sistema não tem lacunas funcionais, foram adicionados os seguintes requisitos:

- *RF19 (Gestão de Perfis):* O sistema deve ter três níveis de acesso: Administrador (Sr. Quim), Técnico (Mister Zé) e Atleta.
- *RF20 (Histórico de Presenças):* O sistema deve permitir a consulta de um relatório de percentagem de comparência por atleta nos últimos 30 dias.
- *RF21 (Localização de Jogos):* O sistema deve permitir anexar um link do Google Maps ao local do jogo para facilitar a navegação dos motoristas das boleias.
- *RNF10 (Capacidade):* O sistema deve suportar até 100 utilizadores registados e 30 acessos simultâneos sem degradação de performance.
- *RNF11 (Idioma):* Toda a interface do sistema, mensagens de erro e notificações devem estar exclusivamente em Português de Portugal.
- *RNF12 (Recuperação):* Em caso de falha no servidor, o sistema deve garantir que os dados de inscrições não tenham perdas superiores às últimas 24 horas (backup diário).

=== Conclusão da Revisão

Ao remover termos vagos como "ajudar", "visual", "rápido" e "fácil", e substituí-los por métricas objetivas (pixels, segundos, níveis de acesso e campos obrigatórios), o projeto do *S.C. "Os Beirões"* passa de uma descrição informal para uma especificação de Engenharia de Software.

O sistema torna-se assim mensurável e verificável: ou o botão possui 44px, ou não possui; ou o aviso surge 15 dias antes da expiração, ou não surge.

\
\
Avaliando o output do agente, é do nosso entender que a resposta foi de encontro ao objetivo e deixou os requisitos menos ambíguos. Prosseguiremos com esta proposta do agente.

== Requisitos funcionais e não funcionais

Será agora feita uma descrição formal dos requisitos elacionados anteriormente, que irá distinguir
entre requisitos de utilizador e requisitos de sistema. Para isso, propusemos o seguinte prompt agregado com a resposta do agente:

#align(center)[
  *Prompt*
]

```
Deves agora descrever formalmente os requisitos funcionais e não funcionais elacionados.

Deverás utilizar o formato de tabela onde descreves,

- Requisito de utilizador

- Fonte

- Área do sistema

- Requisitos do sistema

- Relevância para a aplicação
```

#align(center)[
  *Output*
]

=== Requisitos Funcionais (RF)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O Presidente deve ser capaz de gerir centralizadamente o cadastro e a situação legal dos atletas.],

    [*Fonte*],
    [Sr. Joaquim "Quim" Barrela (Entrevista Inicial)],

    [*Área do sistema*],
    [Gestão de Atletas],

    [*Requisitos de sistema*],
    [
      + O sistema deve permitir a criação de um perfil de atleta com: Nome Completo, CC, Data de Nascimento e Telemóvel.
      + O sistema deve permitir o upload de comprovativos (PDF/Imagem) de exames médicos e seguros.
      + O sistema deve permitir a edição de dados de contacto pelo próprio atleta ou pelo administrador.
    ],

    [*Relevância para a aplicação*],
    [Centraliza a informação que antes estava dispersa em papéis e Excel, garantindo uma base de dados fidedigna para inscrições.]
  ),
  caption: [Gestão de Atletas]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O Administrador deve ter um sistema de alerta visual para documentos prestes a expirar.],

    [*Fonte*],
    [Sr. Joaquim "Quim" Barrela (Entrevista Inicial)],

    [*Área do sistema*],
    [Controlo Documental],

    [*Requisitos de sistema*],
    [
      + O sistema deve calcular automaticamente a validade restante dos documentos.
      + Deve ser apresentado um ícone amarelo para documentos com menos de 15 dias de validade.
      + Deve ser apresentado um ícone vermelho para documentos fora da validade.
      + O sistema deve enviar uma notificação semanal ao Presidente com a lista de atletas em "estado vermelho".
    ],

    [*Relevância para a aplicação*],
    [Previne multas da Associação de Futebol e garante a segurança jurídica dos atletas.]
  ),
  caption: [Controlo de validade documental]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O Treinador deve poder marcar eventos e gerir convocatórias.],

    [*Fonte*],
    [Mister Zé (Simulação de Entrevista)],

    [*Área do sistema*],
    [Planeamento e Operações],

    [*Requisitos de sistema*],
    [
      + O sistema deve permitir criar treinos com data, hora de início/fim e campo.
      + O sistema deve permitir criar convocatórias para jogos selecionando atletas da base de dados.
      + O sistema deve impedir a seleção de atletas com documentos expirados.
    ],

    [*Relevância para a aplicação*],
    [Substitui o uso do WhatsApp para planeamento, evitando perda de informação.]
  ),
  caption: [Planeamento de treinos e jogos]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [Os jogadores devem poder confirmar a disponibilidade e consultar detalhes dos eventos.],

    [*Fonte*],
    [Representante dos Jogadores],

    [*Área do sistema*],
    [Interface do Atleta],

    [*Requisitos de sistema*],
    [
      + O sistema deve apresentar botões binários ("Vou" / "Não Vou").
      + O sistema deve atualizar em tempo real a contagem de confirmações.
      + O sistema deve disponibilizar link para Google Maps do campo de jogo.
    ],

    [*Relevância para a aplicação*],
    [Permite ao treinador saber antecipadamente com quem pode contar.]
  ),
  caption: [Confirmação de presença em eventos]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O clube deve organizar transporte para jogos fora de forma colaborativa.],

    [*Fonte*],
    [Contexto Logístico / Voluntários],

    [*Área do sistema*],
    [Gestão de Boleias],

    [*Requisitos de sistema*],
    [
      + O sistema deve permitir registar viaturas e lugares disponíveis.
      + O atleta deve poder reservar um lugar numa viatura.
      + O sistema deve gerar lista de passageiros por viatura.
    ],

    [*Relevância para a aplicação*],
    [Resolve o problema logístico das boleias para jogos fora.]
  ),
  caption: [Gestão de transporte para jogos]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O Treinador deve poder registar e consultar a assiduidade aos treinos.],

    [*Fonte*],
    [Mister Zé],

    [*Área do sistema*],
    [Relatórios de Performance],

    [*Requisitos de sistema*],
    [
      + O sistema deve apresentar lista rápida de presenças.
      + O sistema deve gerar relatório mensal de comparência.
    ],

    [*Relevância para a aplicação*],
    [Permite avaliar o compromisso dos atletas.]
  ),
  caption: [Controlo de assiduidade]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O sistema deve gerir níveis de acesso para proteger informação sensível.],

    [*Fonte*],
    [Equipa de Desenvolvimento],

    [*Área do sistema*],
    [Segurança e Perfis],

    [*Requisitos de sistema*],
    [
      + Nível Administrador: acesso total.
      + Nível Técnico: acesso a calendários e convocatórias.
      + Nível Atleta: acesso ao perfil e calendário.
    ],

    [*Relevância para a aplicação*],
    [Garante conformidade com RGPD.]
  ),
  caption: [Gestão de permissões e acessos]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O sistema deve permitir envio de alertas de emergência.],

    [*Fonte*],
    [Mister Zé],

    [*Área do sistema*],
    [Comunicação Crítica],

    [*Requisitos de sistema*],
    [
      + O sistema deve possuir funcionalidade de "Notificação Flash".
      + O sistema deve enviar notificação push para todos os atletas.
    ],

    [*Relevância para a aplicação*],
    [Evita deslocações inúteis em cancelamentos de última hora.]
  ),
  caption: [Alertas de emergência]
)

=== Requisitos Não Funcionais (RNF)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O sistema deve ser utilizável por pessoas com pouca experiência tecnológica.],

    [*Fonte*],
    [Sr. Quim],

    [*Área do sistema*],
    [Usabilidade],

    [*Requisitos de sistema*],
    [
      + Interface responsiva para smartphones.
      + Confirmação de presença em no máximo 2 interações.
      + Uso de ícones e cores para indicar estados.
    ],

    [*Relevância para a aplicação*],
    [Facilita a adoção do sistema por utilizadores com baixa literacia digital.]
  ),
  caption: [Usabilidade da aplicação]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O sistema deve ter custo de manutenção nulo para o clube.],

    [*Fonte*],
    [Restrições Orçamentais],

    [*Área do sistema*],
    [Infraestrutura],

    [*Requisitos de sistema*],
    [
      + Utilização de tecnologias open source.
      + Alojamento em plataformas com free tier.
      + Ausência de licenças pagas.
    ],

    [*Relevância para a aplicação*],
    [Torna o projeto viável financeiramente.]
  ),
  caption: [Restrição de custo]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [O sistema deve ser resiliente a falhas de rede.],

    [*Fonte*],
    [Contexto Geográfico],

    [*Área do sistema*],
    [Fiabilidade],

    [*Requisitos de sistema*],
    [
      + Backups diários automáticos.
      + Tempo de resposta inferior a 1 segundo em redes 3G/4G.
      + Guardar progresso local em caso de perda de ligação.
    ],

    [*Relevância para a aplicação*],
    [Protege os dados críticos do clube.]
  ),
  caption: [Fiabilidade do sistema]
)

#figure(
  table(
    align:horizon,
    columns: (30%, 70%),

    [*Requisito de utilizador*],
    [A aplicação deve respeitar idioma local e privacidade dos dados.],

    [*Fonte*],
    [Requisitos Legais],

    [*Área do sistema*],
    [Localização e Privacidade],

    [*Requisitos de sistema*],
    [
      + Interface em Português de Portugal.
      + Eliminação de dados sensíveis até 24h após remoção do perfil.
    ],

    [*Relevância para a aplicação*],
    [Cumpre normas de proteção de dados.]
  ),
  caption: [Privacidade e localização]
)

Após uma análise, a equipa tomou a decisão de avançar o processo tomando o output proposto pelo agente.

== Especificação do software (SRS – IEEE 830/29148)

Prosseguindo o processo de para uma especificação dos requisitos de software, para implementar este ponto, propusemos o seguinte prompt ao agente, que produziu o seguinte output.

#align(center)[
  *Prompt*
]

```
Deves fazer agora a especificação do software segundo o RFC 29148.

Tudo deve ser devidamente justificado e deves intercalar com algum método descrito por Ian Somerville.

```
#align(center)[
  *Output*
]

=== Introdução

==== Propósito

O objetivo deste documento é definir as especificações funcionais e não funcionais para o sistema de gestão do Sport Clube "Os Beirões". O sistema visa substituir processos manuais e informais (papel, Excel disperso, WhatsApp) por uma solução centralizada.

==== Âmbito (Scope)

Conforme sugere Sommerville, o sistema é classificado como um sistema socio-técnico. Não se trata apenas de uma base de dados, mas de uma ferramenta que deve integrar-se na rotina de utilizadores com baixa literacia digital (Sr. Quim e Mister Zé), focando-se em:

- Gestão de ativos (Jogadores)
- Operação desportiva (Treinos e Convocatórias)
- Logística comunitária (Boleias)

=== Descrição Geral

==== Perspetiva do Produto

O software funcionará como uma plataforma *web-mobile* de baixo custo.  
A arquitetura deve respeitar a restrição de "Orçamento Zero", utilizando infraestruturas *Cloud Free Tier*.

==== Características dos Utilizadores

Aplicando o método de Sommerville de análise de *stakeholders*, identificamos que a interface deve ser minimalista. O sistema deve ser desenhado para "falhar com segurança", impedindo que erros do utilizador resultem em infrações legais (ex: jogar sem seguro).

==== Restrições (Constraints)

- *Literacia Digital:* Interface baseada em ícones e cores (conforme RNF01)
- *Conetividade:* Deve operar em zonas de baixa cobertura (Beira Interior)

=== Requisitos Específicos (Conforme ISO/IEC/IEEE 29148)

Nesta secção, os requisitos são detalhados. A ISO 29148 exige que cada requisito seja *necessário*, *não ambíguo* e *verificável*.

==== Requisitos Funcionais (RF)

Aqui, intercalamos a especificação com o método de *Escrita de Requisitos Estruturada* de Sommerville, onde se separa a necessidade do utilizador da especificação do sistema.

==== RF – Gestão de Atletas

#figure(
table(
align: horizon,
columns: (30%, 70%),
[*Requisito de utilizador*], [O Presidente deve ser capaz de gerir centralizadamente o cadastro e a situação legal dos atletas.],
[*Fonte*], [Sr. Joaquim "Quim" Barrela (Entrevista Inicial)],
[*Área do sistema*], [Gestão de Atletas],
[*Requisitos de sistema*], [
+ O sistema deve permitir a criação de um perfil de atleta com: Nome Completo, CC, Data de Nascimento e Telemóvel.
+ O sistema deve permitir o upload de comprovativos (PDF/Imagem) de exames médicos e seguros.
+ O sistema deve permitir a edição de dados de contacto pelo próprio atleta ou pelo administrador.
],
[*Relevância*], [Centraliza a informação que antes estava dispersa, garantindo uma base de dados fidedigna.]
),
caption: [Gestão de Atletas]
)

==== RF – Controlo Documental (Sistema de Semáforo)

*Justificação Técnica:* Este requisito é uma *Regra de Negócio Crítica*. Sommerville recomenda que requisitos críticos possuam mecanismos de notificação proativos.

#figure(
table(
align: horizon,
columns: (30%, 70%),
[*Requisito de utilizador*], [O Administrador deve ter um sistema de alerta visual para documentos prestes a expirar.],
[*Fonte*], [Sr. Joaquim "Quim" Barrela (Entrevista Inicial)],
[*Área do sistema*], [Controlo Documental],
[*Requisitos de sistema*], [
+ O sistema deve calcular automaticamente a validade restante dos documentos.
+ Deve ser apresentado um ícone amarelo para documentos com menos de 15 dias de validade.
+ Deve ser apresentado um ícone vermelho para documentos fora da validade.
+ O sistema deve enviar uma notificação semanal ao Presidente com a lista de atletas em estado vermelho.
],
[*Relevância*], [Previne multas da Associação de Futebol e garante a segurança jurídica.]
),
caption: [Controlo de validade documental]
)

==== RF – Planeamento e Operações

#figure(
table(
align: horizon,
columns: (30%, 70%),
[*Requisito de utilizador*], [O Treinador deve poder marcar eventos e gerir convocatórias.],
[*Fonte*], [Mister Zé (Simulação de Entrevista)],
[*Área do sistema*], [Planeamento e Operações],
[*Requisitos de sistema*], [
+ O sistema deve permitir criar treinos com data, hora de início/fim e campo.
+ O sistema deve permitir criar convocatórias para jogos selecionando atletas da base de dados.
+ O sistema deve impedir a seleção de atletas com documentos expirados.
],
[*Relevância*], [Substitui o WhatsApp, evitando a perda de informação crítica.]
),
caption: [Planeamento de treinos e jogos]
)

==== RF – Interface de Confirmação (Atleta)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[*Requisito de utilizador*], [Os jogadores devem poder confirmar a disponibilidade e consultar detalhes dos eventos.],
[*Fonte*], [Representante dos Jogadores],
[*Área do sistema*], [Interface do Atleta],
[*Requisitos de sistema*], [
+ O sistema deve apresentar botões binários ("Vou" / "Não Vou").
+ O sistema deve atualizar em tempo real a contagem de confirmações.
+ O sistema deve disponibilizar link para Google Maps do campo de jogo.
],
[*Relevância*], [Permite ao treinador saber antecipadamente com quem pode contar.]
),
caption: [Confirmação de presença em eventos]
)

==== RF – Logística de Transporte

#figure(
table(
align: horizon,
columns: (30%, 70%),
[*Requisito de utilizador*], [O clube deve organizar transporte para jogos fora de forma colaborativa.],
[*Fonte*], [Contexto Logístico / Voluntários],
[*Área do sistema*], [Gestão de Boleias],
[*Requisitos de sistema*], [
+ O sistema deve permitir registar viaturas e lugares disponíveis.
+ O atleta deve poder reservar um lugar numa viatura.
+ O sistema deve gerar lista de passageiros por viatura.
],
[*Relevância*], [Resolve o problema logístico das boleias.]
),
caption: [Gestão de transporte para jogos]
)

==== RF – Assiduidade e Segurança

#figure(
table(
align: horizon,
columns: (30%, 70%),
[*Requisito de utilizador*], [O sistema deve gerir níveis de acesso e registar assiduidade.],
[*Fonte*], [Equipa de Desenvolvimento / Mister Zé],
[*Área do sistema*], [Controlo e Segurança],
[*Requisitos de sistema*], [
+ Apresentar lista rápida de presenças pós-treino.
+ Níveis de acesso: Admin (total), Técnico (desportivo), Atleta (pessoal).
],
[*Relevância*], [Avalia compromisso e garante conformidade com RGPD.]
),
caption: [Assiduidade e Segurança]
)

==== Requisitos Não Funcionais (RNF)

A norma ISO 29148 exige que os RNFs sejam quantificáveis. Sommerville complementa isto sugerindo que a fiabilidade e usabilidade são cruciais em sistemas de "carolice".

==== RNF – Usabilidade (Fator Crítico de Sucesso)

#figure(
table(
align: horizon,
columns: (30%, 70%),
[*Requisito de utilizador*], [O sistema deve ser utilizável por pessoas com pouca experiência.],
[*Fonte*], [Sr. Quim],
[*Área do sistema*], [Usabilidade],
[*Requisitos de sistema*], [
+ Interface responsiva (Mobile-first).
+ Confirmação de presença em no máximo 2 interações.
+ Design baseado no sistema de semáforo (Cores > Texto).
],
[*Relevância*], [Garante a adoção por utilizadores seniores e em campo.]
),
caption: [Usabilidade]
)

==== RNF – Infraestrutura e Fiabilidade

#figure(
  table(
    align: horizon,
    columns: (30%, 70%),
    [*Requisito de utilizador*], [Custo zero e resistência a falhas.],
    [*Fonte*], [Restrições Orçamentais / Geográficas],
    [*Área do sistema*], [Infraestrutura],
    [*Requisitos de sistema*], [
    + Tecnologias *Open Source* e *Free Tier*.
    + Resposta < 1s em redes móveis (3G/4G).
    + Backups diários e *Offline Sync* básico (Guardar progresso local).
    ],
    [*Relevância*], [Torna o projeto viável e protege os dados contra quedas de rede.]
  ),
  caption: [Infraestrutura e Fiabilidade]
)

=== Validação de Requisitos (Método de Sommerville)

Para garantir que esta especificação está correta, serão aplicados os seguintes métodos de Sommerville:

- *Verificação de Omissões:* Foi adicionado o requisito de níveis de acesso para garantir que jogadores não acedam a dados sensíveis de outros colegas.
- *Prototipagem de Baixa Fidelidade:* Antes da codificação, serão apresentados *mockups* em papel ao Sr. Quim para validar se o sistema de semáforo é intuitivo.
- *Teste de Aceitação:* Cada requisito funcional possui um critério de sucesso binário (ex: "O sistema impediu a convocatória do jogador X por falta de seguro? Sim/Não").

=== Aprovação

- *Responsável Técnico:* Equipa de Desenvolvimento  
- *Aprovação do Cliente:* Sr. Joaquim "Quim" Barrela (Presidente S.C. Os Beirões)


#pagebreak()

#include "use_cases.typ"
