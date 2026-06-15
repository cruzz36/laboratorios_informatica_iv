= Introdução
// Este relatório descreve o desenvolvimento inicial de um sistema
// de gestão para a oficina de reparação de trotinetes, a _Nexus_,
// empresa conceituada na área da reparação de trotinetes.

Durante este relatório, tratamos desde a identificação dos
requisitos e construção do sistema até à elaboração dos esboços
de interfaces que preveem o design do sistema e a operação da
aplicação.

Cada fase for minuciosamente planeada para garantir que o
sistema seja operacional, expansível e adequado às necessidades
específicas dos seus utilizadores.

Este documento atua como guia para execução técnica, confirmação
de requisitos, de forma a garantir o cumprimento das expectativas
do cliente.




// <\<Esta secção acolherá uma descrição concisa do caso de estudo seleccionado.>>
== Apresentação do Caso de Estudo

O Clube Desportivo Atlântico foi escolhido como objeto deste estudo. Este lida com problemas de gestão causados pelo crescimento do clube, nomeadamente a criação de novas equipas para competições, o rastreio inconveniente da participação de atletas/equipas em competições e o respetivo desempenho, gestão dos pagamentos.
A direção técnica também apresenta dificuldade crescente em tomar decisões, gerada pelas questões indicadas.

Com isto, o sistema criado tem como finalidade endereçar cada um destes problemas, com a finalidade principal de centralizar a administração do clube, melhorando o rastreio da performance dos atletas ou equipas em competições, gestão de instalações e uso das mesmas, rastreio do pagamento das quotas, e a geração de relatórios para auxílio da direção na tomada de decisões relativamente ao clube.

== Estrutura do Relatório
// <\<Após a leitura da introdução de um relatório é "simpático" apresentar uma breve descrição daquilo que se vai encontrar nos demais capítulos do relatório.>>

Este relatório foi elaborado de maneira clara e sequencial, onde são apresentadas todas as etapas realizadas no desenvolvimento deste sistema.

O documento possui as seguintes etapas:

- *Introdução do projeto*
  - Apresentação do caso de estudo
  - Contextualização do problema
  - Motivação e objetivos
  - Justificação da utilidade do sistema
  - Estabelecimento da identidade do projeto
  - Identificação de recursos necessários
  - Maqueta do sistema
  - Definição de medidas de sucesso
  - Plano de desenvolvimento
- *Especificação dos Requisitos de Software*
- *Especificação e Modelação do Sistema*
- *Conceção do Sistema e Base de Dados*
- *Design das Interfaces do Sistema*
- *Implementação do Sistema*

== Contextualização

// <\<Nesta secção deverá ser apresentado o contexto no qual se desenvolve o caso de estudo seleccionado.>>

Sob o céu dourado do entardecer português, onde o som distante do mar se mistura com o entusiasmo das bancadas, nasce o *Clube Desportivo Atlântico* — uma instituição que respira paixão, tradição e compromisso com o desenvolvimento desportivo.

Fundado a 18 de junho de 2010 por Miguel Andrade, antigo atleta federado e apaixonado pelo associativismo local, o clube surge da vontade de criar uma estrutura organizada e sustentável que promovesse o desporto como ferramenta de inclusão, formação e excelência competitiva. Atualmente presidente da direção técnica, Miguel acreditava que o talento português precisava de acompanhamento estruturado, dados concretos e visão estratégica para prosperar.

Situado na cidade de Aveiro, numa zona privilegiada próxima da ria e de amplos espaços verdes, o Clube Desportivo Atlântico dispõe de um complexo moderno composto por campo de futebol relvado sintético, pavilhão polidesportivo, piscina olímpica, ginásio de preparação física e área administrativa centralizada.

O clube integra diversas modalidades, nomeadamente futebol, fusal, andebol, natação e atletismo, organizadas por escalões etários desde os iniciados até aos seniores. Cada equipa é acompanhada por treinadores certificados e técnicos especializados, assegurando um acompanhamento próximo e contínuo dos atletas.

A estrutura organizacional do Atlântico assenta numa gestão rigorosa e tecnológica. Todos os atletas são registados no momento da inscrição, sendo monitorizados dados relativos a presenças em treinos, participações em competições oficiais, resultados obtidos e evolução estatística ao longo das épocas desportivas. Esta informação permite à direção técnica tomar decisões fundamentadas, ajustando planos de treino, redefinindo estratégias competitivas e promovendo o desenvolvimento individual.

A participação em campeonatos distritais e nacionais representa momentos determinantes para o clube. Cada jogo, cada prova e cada marca alcançada é registada e analisada, gerando relatórios de desempenho detalhados que apoiam a definição de objetivos futuros.

No plano financeiro e administrativo, o Clube Desportivo Atlântico mantém um controlo rigoroso das quotas mensais, inscrições, mensalidades e pagamentos extraordinários. Relatórios financeiros periódicos permitem avaliar a sustentabilidade do clube, identificar necessidades de investimento e garantir transparência junto dos associados e parceiros.

O ambiente do clube combina modernidade com tradição portuguesa. As instalações apresentam tons claros, revestimentos em madeira natural e painéis decorativos que homenageiam atletas que marcaram a história da instituição. No bar do clube, o aroma de café e pastelaria tradicional portuguesa acompanha conversas animadas entre atletas, treinadores e familiares após os treinos e competições, reforçando o espírito comunitário que caracteriza o Atlântico.

Mais do que um espaço competitivo, o Clube Desportivo Atlântico é um projeto de desenvolvimento humano e social. Através de uma gestão estruturada e orientada por dados, procura equilibrar paixão e organização, tradição e inovação, formando atletas preparados para vencer dentro e fora de campo.

== Motivação e Objectivos
// <\<Esta secção acolherá os diversos motivos, acompanhados por uma breve descrição, que conduziram à proposta e ao desenvolvimento do trabalho, assim como a apresentação detalhada dos diversos objectivos a alcançar com a sua realização.>>

O Clube Desportivo Atlântico pretende implementar um sistema de gestão desportiva integrado, motivado pelo crescimento acelerado da instituição e pela necessidade de melhorar a organização interna, o acompanhamento do desempenho desportivo e o apoio à tomada de decisão estratégica.

Com o aumento do número de atletas, equipas e modalidades, a gestão manual e dispersa da informação tornou-se insuficiente, originando dificuldades no controlo de participações, resultados, utilização de instalações e rastreio do pagamento das quotas. Assim, o sistema surge como uma solução centralizadora e estruturante.

A seguir, apresentam-se as principais motivações e objetivos.


=== Motivações

- *Centralizar a informação administrativa e desportiva*

  O crescimento do clube levou à dispersão de informação por diferentes ficheiros, documentos e responsáveis. A inexistência de uma plataforma única dificulta o acesso rápido a dados relevantes sobre atletas, equipas, competições, instalações e transportes.
  
  A implementação do sistema permitirá reunir toda a informação num único ambiente digital, acessível à direção técnica e administrativa, promovendo maior organização, controlo e eficiência operacional.

-  *Melhorar o rastreio da participação e desempenho desportivo*

  O acompanhamento da participação de atletas e equipas em competições tem sido realizado de forma pouco estruturada, dificultando a análise comparativa entre épocas, escalões e modalidades.
  
  O sistema permitirá registar presenças em treinos, convocatórias, participações em competições e resultados obtidos, possibilitando a geração de estatísticas detalhadas e relatórios de desempenho que apoiarão a evolução técnica e estratégica do clube.

- *Apoiar a gestão de instalações*

  Com o aumento do número de equipas, tornou-se mais complexa a gestão de horários de treino, utilização de espaços.
  
  A inexistência de um controlo centralizado pode originar conflitos de horários, sobreposição de reservas.

  A aplicação permitirá gerir a ocupação das instalações, planear treinos, garantindo maior eficiência logística e melhor planeamento das atividades.

- *Controlar o pagamento das quotas por parte dos sócios*

  O crescimento do clube tem levado a um aumento de sócios, que outrora eram geridos de forma pouco formal, recaindo sobre a confiança de que os adeptos pagariam as devidas quotas.

  Este rastreio tornou-se obsoleto com o número de sócios do clube, levando a que muitos não pagassem, usufruindo de bens ou descontos apenas para os sócios.

  O sistema deverá manter registo dos pagamentos feitos, onde seja impedida a utilização dos benefícios da aplicação e dos sócios do clube caso a quota não seja paga.
  
-  *Facilitar a tomada de decisão da direção técnica*

  A direção técnica enfrenta dificuldades crescentes na tomada de decisões estratégicas devido à falta de dados organizados e atualizados.
  
  O sistema disponibilizará relatórios desportivos e administrativos consolidados, permitindo analisar indicadores-chave como taxa de assiduidade, evolução de resultados, desempenho por modalidade, custos operacionais e receitas provenientes de quotas.


=== Objetivos

- *Melhorar a eficiência organizacional*

  A centralização e digitalização da informação permitirão reduzir tarefas administrativas repetitivas, minimizar erros humanos e acelerar processos de consulta e atualização de dados.
  
  Com uma gestão mais eficiente, o clube poderá dedicar mais recursos ao desenvolvimento desportivo.


- *Otimizar o acompanhamento do desempenho desportivo*

  Um dos principais objetivos do sistema é possibilitar a análise contínua da performance dos atletas e equipas.
  
  Através de estatísticas detalhadas e relatórios periódicos, será possível identificar padrões de evolução, pontos fortes e áreas de melhoria, permitindo decisões mais fundamentadas na constituição de equipas e definição de estratégias competitivas.

- *Garantir melhor planeamento logístico*
  
  A gestão estruturada das instalações permitirá evitar conflitos de utilização, atrasos e falhas organizacionais.

  Com uma visão global dos recursos disponíveis, será possível planear treinos de forma mais eficaz e equilibrada.

- *Reforçar a sustentabilidade financeira*

  O sistema permitirá um controlo mais rigoroso das quotas, pagamentos e despesas associadas às atividades desportivas.
  
  Através de relatórios financeiros claros e atualizados, a direção poderá avaliar a sustentabilidade do clube e planear investimentos futuros com maior segurança.

- *Apoiar decisões estratégicas baseadas em dados*

  Ao disponibilizar relatórios consolidados e indicadores relevantes, o sistema pretende transformar dados operacionais em informação estratégica.
  
  Este objetivo visa fortalecer a capacidade de planeamento da direção técnica, promovendo um crescimento sustentável e estruturado do Clube Desportivo Atlântico.

  
== Justificação da utilidade do sistema

=== Justificação do sistema

O crescimento do Clube Desportivo Atlântico trouxe consigo novos desafios organizacionais que ultrapassam a capacidade dos métodos tradicionais de gestão.

A expansão do número de equipas e modalidades, a participação frequente em competições e a necessidade de gerir instalações e transportes exigem um sistema integrado que permita:

- Centralizar informação administrativa e desportiva;

- Monitorizar o desempenho de atletas e equipas;

- Controlar a utilização de instalações e o pagamento das quotas;

- Gerar relatórios de apoio à decisão.

A ausência de um sistema estruturado dificulta a análise histórica de resultados, compromete o planeamento logístico e aumenta o risco de erros administrativos.

Assim, a implementação desta solução justifica-se pela necessidade de modernizar a gestão do clube, tornando-a mais organizada, eficiente e orientada por dados.

== Estabelecimento da Identidade do Projeto

#figure(
  table(
    columns: 2 * (1fr,),
    fill: (x,y) => if y == 0 { rgb("0a2a49")},
    align: horizon,
    text(white)[Atributo],text(white)[Descrição],
    [Nome],[Clube Desportivo Atlântico],
    [Categoria],[Sistema de gestão de clubes],
    [Idiomas disponíveis],[Português],
    [Faixa etária],[+16],
    [Propósito],[Acompanhamento de atletas, gestão de instalações e geração de relatórios],
    [Acrónimo],[CDA],
    [Tempo de execução],[4 meses],
    [Responsáveis],[David Figueiredo, Hugo Soares, Rafael Rodrigues, Rui Cruz],
    [Logótipo],[#figure(
      image("../images/logo_clube.png",width: 50%),
      kind: image
    )],
  ),
  caption: [Identidade do Projeto],
)

== Identificação dos recursos necessários

De forma a planear e desenvolver o sistema de gestão pretendido, é essencial
mobilizar a equipa de profissionais, assim como dispor os recursos materiais
adequados. Estes serão cruciais para garantir o sucesso da implementação do
sistema.

=== Recursos humanos

A *equipa de desenvolvimento* qualificada será responsável pela elaboração
do software a ser implementado. Será estabelecido contacto direto com os
*profissionais da empresa* de forma a estudar o funcionamento da mesma,
garantindo que a solução atende a todas as suas necessidades. Será
fundamental a colaboração com os atletas ou treinadores, para garantir que
o software cumpre os requisitos para rastear a performance dos atletas ou
equipas com os dados que sejam do interesse dos mesmos.

=== Recursos de hardware

Para o desenvolvimento e implementação deste sistema, serão necessários os
seguintes serão necessários:

- *Servidores* : serão necessários pelo menos 2 servidores, sendo um para
  hospedar a base de dados. O outro deverá hospedar a aplicação. Isto
  garante um desempenho otimizado e a segurança necessária para armazenar
  e processar grandes volumes de informação.

- *Computadores  de desenvolvimento* : a equipa de desenvolvimento irá 
  utilizar máquinas dedicadas com capacidade de processamento suficiente
  para realizar as tarefas de programação, testes e implementação do
  sistema.

- *Recursos de software* : O sucesso do desenvolvimento do software 
  depende de ferramentas específicas que possibilitem a modelação, o
  desenvolvimento e a gestão eficiente de dados e processos. Entre os
  principais recursos de software destacam se:
    - *Visual Paradigm* - modelação da aplicação a ser desenvolvida
    - *Figma* - Design de interfaces
    - *MySQL Server* - Base de dados escolhida para armazenar informção 
      gerida pela solução
    - *Vue* - Framework selecionada para desenvolvimento do frontend da
      aplicação através da web
    - *Python+Flask* - Framework escolhida para desenvolvimento do backend 
      da aplicação
    - *Git + GitHub* - Software de controlo de versões do código,
      utilizado para garantir o trabalho colaborativo entre os
      desenvolvedores

A combinação dos recursos humanos especializados, uma infraestrutura 
tecnológica adequada, e as ferramentas de software e gestão 
mencionadas irá permitir o desenvolvimento de um sistema robusto e 
eficiente enquadrado no contexto do clube.

== Maquete do sistema

#figure(
  image("../images/maqueta.png",width: 70%),
)

== Definição de medidas de sucesso

Considera-se que a implementação de um sistema de gestão para um clube desportivo
terá um impacto significativo e positivo na eficiência operacional e administrativa
do clube. Ao centralizar toda a informação relativa a atletas, equipas, treinos,
competições e pagamentos numa única plataforma, espera-se uma redução de 40% a 60%
no tempo despendido em tarefas administrativas manuais, como o registo de presenças,
o controlo de quotas e a elaboração de relatórios. Esta automatização permitirá que
os recursos humanos da direção técnica sejam redirecionados para atividades de maior
valor estratégico, contribuindo para um aumento da eficiência interna estimado entre
50% a 65%.

A centralização do controlo financeiro, com distinção clara entre quotas e
pagamentos de inscrição, deverá reduzir em cerca de 70% os casos de quotas em atraso
não identificadas atempadamente, diminuindo igualmente o volume de contactos manuais
com sócios para regularização de pagamentos em aproximadamente 50%. No que diz
respeito à gestão desportiva, a disponibilização automática de estatísticas de
desempenho e relatórios de participação em competições permitirá à direção técnica
tomar decisões mais informadas, com uma redução estimada de 35% no tempo necessário
para preparar relatórios periódicos.

A adoção do sistema deverá ainda reduzir em cerca de 30% os erros associados à
gestão de inscrições e convocatórias, dado que o controlo de elegibilidade dos
atletas — incluindo verificação de presenças mínimas e ausência de quotas em atraso
— será realizado de forma automática. Em consequência destas melhorias, espera-se um
aumento da satisfação dos sócios e atletas em cerca de 60%, resultante de uma maior
transparência nos processos do clube e de uma comunicação mais célere e organizada.
Em termos globais, a solução desenvolvida deverá representar um ganho substancial na
qualidade do serviço prestado pelo clube, reforçando simultaneamente a sua capacidade
de crescimento e a sustentabilidade da sua gestão a longo prazo.



== Plano de desenvolvimento (GANTT)


Para garantir o sucesso da implementação do sistema, o Sr. Andrade, juntamente com a
administração e com a equipa de engenheiros, elaborou um plano de trabalho abrangente,
representado pelo seguinte Diagrama de GANTT.

Iniciamos 



// =================================================================

// = Sugestões para Escrita do Relatório

// == Sugestões Gerais

// <\<O presente documento deverá servir de base para a escrita do relatório do trabalho realizado.>>

// <\<O tipo de letra a utilizar deverá ser Arial.. Porém recomenda-se em situações de escrita de excertos de programas a utilização do tipo de letra Courier New.>>
 
// <\< Alguns estilos documento: Heading1, Heading2, Heading3, Normal e Footnote Text; foram especialmente modificados para os relatórios da presente disciplina.>>
 
// <\<Os formatos e estilos de letra não devem estar constantemente a ser modificados ao longo do relatório. Tal situação dará origem a um relatório com um formato e apresentação muito heterogénea e com um aspecto pouco consistente.>>

// == Termos Estrangeiros
// <\<Os termos estrangeiros utilizados deverão ser apresentados num formato diferente do resto do texto, por exemplo: _Data Warehouse_ (em itálico) ou "Data Warehouses" (entre aspas), devendo ser evitados sempre que se conheça uma tradução correcta para português. Para validação desses termos existem vários dicionários no mercado que poderão ser úteis.>>

// == Tabelas e Figuras
// <\<Caso seja necessário introduzir figuras ou tabelas no corpo do documento, estas devem seguir os formatos que se apresentam de seguida. Qualquer figura ou tabela deverá ter uma legenda associada, devendo esta estar correctamente apresentada no índice respectivo no início do relatório.>>

// #figure(
//   caption: "Ilustração de inserção de uma figura e legenda.",
//   kind: image,
//   image("images/example.png", width: 70%)
// )

// \

// #figure(
//   caption: "Ilustração de inserção de uma tabela e sua legenda.",
//   kind: table,
//   table(
//     columns: 5 * (1fr,), 
//     stroke: (dash: "densely-dotted", thickness: 0.75pt), 
//     fill: (x, y) => if y == 0 { gray.lighten(50%) },
//     [*Column 1*], [*Column 2*], [*Column 3*], [*Column 4*], [*Column 5*],
//     [Column 1], [Column 2], [Column 3], [Column 4], [Column 5],
//     [Column 1], [Column 2], [Column 3], [Column 4], [Column 5],
//     [Column 1], [Column 2], [Column 3], [Column 4], [Column 5],
//   )
// )
