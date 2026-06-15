= Especificação de Requisitos de Software

== Apresentação da estratégia e método

No desenvolvimento do projeto para o CDA, realizou-se uma abordagem estruturada para o levantamento de requisitos. Tendo em conta a necessidade de garantia da correspondência do sistema às exigências dos grupos de utilizadores que o irão utilizar, começámos por uma fase de investigação detalhada sobre o funcionamento interno do clube e dos serviços problemáticos.

Deram-se, então, entrevistas com perguntas pré-definidas, ajustadas consoante o papel que desempenha no clube.

+ *Reuniões*
  + Realizámos diversas reuniões com o Sr. Andrade, Diretor da equipa técnica, para compreender os
    objetivos gerais do sistema.
  + Reunimos com o conselho executivo, para determinar as informações que devem estar presentes nos
    relatórios, a frequência com que estes devem ser gerados, etc.
  + Entrevistámos os técnicos do clube, para determinar a estratégia mais eficiente para otimizar a
    reserva das instalações e determinar as informações necessárias para manter um rastreio da
    performance dos jogadores, dependendo da modalidade que praticam.
  + Também foram realizadas reuniões com os vendedores da loja do clube para entender como funcionam
    os benefícios dos sócios, e as condições de pagamento das quotas.
    
+ *Análise de documentação*
  A investigação da documentação interna da empresa, incluindo o rastreio mantido dos atletas, dos
  documentos onde era reservada a utilização do espaço.

== Introdução
#align(left)[
  *Projeto*: Sistema de Gestão do Clube Desportivo Atlântico (CDA) \ 
  *Data*: 22 de Fevereiro de 2026 \
  *Versão*: 1.0
]
  
=== Propósito
  O propósito do Sistema de Gestão do Clube (CMS) é facilitar o funcionamento do clube, através da 
  centralização dos processos num único sistema. Isto permitirá que atletas mantenham um registo
  de performance em competições/encontros, a equipa técnica seja capaz de gerir os atletas e
  reservar instalações, e.g. para treinos. O rastreio do pagamento das quotas por parte dos sócios
  também dever ser monitorizada pelo sistema. Adicionalmente, serão gerados relatórios
  sobre o estado do sistema, i.e. informações relevantes para ajudar a direção executiva
  na tomada de decisões informadas sobre o clube.
  
  === Escopo do projeto

  O sistema irá centralizar a gestão administrativa, desportiva e financeira do clube. Isto inclui a gestão de atletas, equipas, instalações, controlo de presenças, registo de resultados e rastreio do pagamento de quotas.
  O sistema não irá processar diretamente transações financeiras bancárias (apenas registará o estado do pagamento) nem gerir as redes sociais do clube.

  === Contexto
  O software será uma aplicação web centralizada que substituirá os processos manuais e ficheiros dispersos atualmente utilizados pelo clube. O foco é fornecer dados em tempo real para apoiar a tomada de decisão da direção técnica (liderada por Miguel Andrade) e automatizar o bloqueio de privilégios a sócios com quotas em atraso.

== Referências

== Espeficifação dos requisitos
=== Funcionais//: What the system does.

==== Atletas

#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RF*],[Alta],[O sistema deve manter o registo\ das competições oficiais dos atletas],
    [*RF*],[Baixo],[O sistema deve manter uma avaliação do atleta, baseada na performance, e 
  feedback da equipa técnica],
    [*RF*],[Alta],[O sistema deve permitir registar um novo atleta, incluindo nome, data de nascimento, género, contacto e modalidade],
    [*RF*],[Alta],[O sistema deve permitir associar o atleta a um escalão com base na idade ou categoria definida],
    [*RF*],[Alta],[O sistema deve permitir editar os dados de um atleta existente],
    [*RF*],[Alta],[O sistema deve permitir desativar um atleta, mantendo o histórico desportivo e financeiro],
    [*RF*],[Alta],[O sistema deve permitir consultar a lista de atletas ativos e inativos],
    [*RF*],[Alta],[O sistema deve permitir registar a inscrição anual de um atleta numa modalidade],
    [*RF*],[Alta],[O sistema deve permitir associar a inscrição a uma época desportiva],
    [*RF*],[Alta],[O sistema deve permitir consultar o estado da inscrição (ativa, suspensa, cancelada)],
    [*RF*],[Alta],[O sistema deve impedir a participação em treinos ou competições caso a inscrição não esteja ativa],
    
    [*RF*],[Alta],[O sistema deve permitir associar um atleta a uma (ou mais) equipa(s)],  
  ),
  caption: [Requisitos funcionais de rastreio de atletas \#1],
)

#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RF*],[Média],[O sistema deve permitir alterar a equipa de um atleta, mantendo o histórico de equipas anteriores],
    [*RF*],[Alta],[O sistema deve permitir consultar os atletas associados a cada equipa],
    [*RF*],[Alta],[O sistema deve permitir registar a presença ou ausência de atletas em treinos],
    [*RF*],[Média],[O sistema deve permitir justificar faltas],
    [*RF*],[Alta],[O sistema deve permitir consultar o histórico de presenças por atleta],
    [*RF*],[Média],[O sistema deve permitir gerar estatísticas de assiduidade por atleta e por equipa],
    [*RF*],[Alta],[O sistema deve permitir convocar atletas para competições],
    [*RF*],[Alta],[O sistema deve permitir registar a participação efetiva do atleta na competição],
    [*RF*],[Alta],[O sistema deve permitir registar resultados individuais (ex: golos, pontos, tempos, classificações)],
    [*RF*],[Alta],[O sistema deve permitir consultar o histórico de competições de cada atleta],
    [*RF*],[Alta],[O sistema deve permitir registar avaliações técnicas periódicas dos atletas],
    [*RF*],[Alta],[O sistema deve permitir consultar estatísticas de desempenho individual por época],
    [*RF*],[Baixa],[O sistema deve permitir gerar relatórios comparativos de desempenho entre atletas da mesma equipa],
    [*RF*],[Alta],[O sistema deve permitir registar informação sobre aptidão\ médica do atleta],
    [*RF*],[Alta],[O sistema deve permitir registar lesões e períodos de indisponibilidade],
    [*RF*],[Alta],[O sistema deve impedir a convocação de atletas marcados como indisponíveis por lesão],
    [*RF*],[Alta],[O sistema deve permitir registar quotas associadas ao atleta],
  ),caption: [Requisitos funcionais de rastreio de atletas \#2]
)

#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RF*],[Alta],[O sistema deve permitir registar pagamentos efetuados],
    [*RF*],[Alta],[O sistema deve permitir consultar o estado financeiro do atleta (regularizado ou em dívida)],
    [*RF*],[Alta],[O sistema deve impedir a participação em competições caso existam pagamentos em atraso, caso essa regra esteja ativa],
    [*RF*],[Alta],[O sistema deve permitir gerar relatórios de desempenho desportivo por atleta],
    [*RF*],[Média],[O sistema deve permitir gerar relatórios administrativos por atleta (inscrições, pagamentos, presenças)],
    
  ),caption: [Requisitos funcionais de rastreio de atletas \#3]
)

==== Instalações

#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RF*],[Alta],[O sistema deve permitir a\ reserva de uma\ instalação 
    ou secção/secções de uma instalação],
    [*RF*],[Alta],[O sistema deve permitir cancelar a reserva durante intervalos de tempo arbitrários, ditadas por algum *administrador/funcionário*],
    [*RF*],[Alta],[O sistema deve impedir a reserva de dois espaços em simultâneo],
    [*RF*],[Médio],[O sistema deve permitir registar uma nova instalação, incluindo designação, tipo, localização e capacidade máxima],
    [*RF*],[Médio],[O sistema deve permitir editar os dados de uma instalação existente],
    [*RF*],[Médio],[O sistema deve permitir desativar uma instalação, mantendo o histórico de utilizações],
    [*RF*],[Alta],[O sistema deve permitir consultar a lista de instalações ativas e inativas],
    [*RF*],[Alta],[O sistema deve permitir associar um tipo à instalação (ex: campo exterior, pavilhão, ginásio, sala de musculação, piscina)],
    [*RF*],[Baixo],[O sistema deve permitir registar características específicas da instalação (ex: piso sintético, relvado natural, iluminação noturna, balneários)],
    [*RF*],[Alta],[O sistema deve permitir associar modalidades compatíveis a cada instalação],
    [*RF*],[Médio],[O sistema deve permitir associar uma instalação a uma equipa para um período regular (ex: treinos semanais)],
    [*RF*],[Baixo],[O sistema deve permitir associar instalações a eventos especiais organizados pelo clube],
    [*RF*],[Médio],[O sistema deve permitir consultar o histórico de utilização de uma instalação por equipa ou evento],
    
    
    // [*RF6*],[Alta],[],
  ),
  caption: [Requisitos funcionais de gestão de instalações \#1],
)

#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RF*],[Médio],[O sistema deve permitir registar ocorrências ou problemas numa instalação],
    [*RF*],[Alta],[O sistema deve permitir alterar o estado da instalação (ex: disponível, em manutenção, indisponível)],
    [*RF*],[Alta],[O sistema deve impedir reservas quando a instalação estiver marcada como indisponível ou em manutenção],
    [*RF*],[Alta],[O sistema deve permitir registar datas previstas de manutenção],
    [*RF*],[Alta],[O sistema deve permitir registar custos de manutenção associados a cada instalação],
    [*RF*],[Alta],[O sistema deve permitir gerar relatórios de custos por instalação e por período temporal],
    [*RF*],[Alta],[O sistema deve permitir calcular a taxa de utilização de cada instalação num determinado período],
    [*RF*],[Alta],[O sistema deve permitir gerar relatórios de ocupação das instalações],
    [*RF*],[Alta],[O sistema deve permitir gerar relatórios comparativos de utilização entre instalações]
  ),caption: [Requisitos funcionais de gestão de instalações \#2])

#pagebreak()

==== Gestão da equipa técnica

#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RF*],[Alta],[O sistema deve permitir que a seleção de um 
    grupo de altetas para uma dada competição],
    [*RF*],[Alta],[O sistema deve permitir a\ remoção de atletas da seleção],
    [*RF*],[Médio],[O sistema deve permitir\ alterações entre equipa titular\ 
    e atletas para substituição],
    [*RF*],[Alta],[O sistema deve permitir registar membros da equipa técnica (treinador, principal, adjuntos, preparador físico, fisioterapeuta, diretor técnico, etc.)],
    [*RF*],[Alta],[O sistema deve permitir associar: dados pessoais (nome, contacto, data de nascimento), função no clube, modalidade e escalão e certificações e licensas],
    [*RF*],[Médio],[O sistema deve permitir ativar/desativar membros da equipa técnica],
    [*RF*],[Médio],[O sistema deve permitir associar membros da equipa técnica a uma ou mais equipas/escalões],
    [*RF*],[Médio],[O sistema deve permitir definir: Treinador principal, Treinador adjunto, outros elementos técnicos],
    [*RF*],[Médio],[O sistema deve impedir que existam dois treinadores principais ativos na mesma equipa ao mesmo tempo],
    [*RF*],[Alta],[O sistema deve associar a cada treino: uma equipa (e/ou atleta se for o caso), uma data e hora e os técnicos responsáveis],
    [*RF*],[Alta],[O sistema deve permitir que os membros da equipa técnica: criem planos de treino, definam objetivos de treino, registem os exercícios realizados],
    [*RF*],[Alta],[O sistema deve permitir registar presenças dos membros do clube num treino e numa competição],
    
    
  ),
  caption: [Requisitos funcionais de Gestão da equipa técnica \#1],
)
#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RF*],[Alta],[O sistema deve permitir consultar histórico de assiduidade da equipa técnica],
    [*RF*],[Alta],[O sistema deve permitir: avaliar o desempenho dos treinadores (ex: resultados da equipa, evolução dos atletas) e consultar estatísticas associadas às equipas sob responsabilidade de cada técnico],
    [*RF*],[Alta],[O sistema deve gerar relatórios de desempenho por treinador],
    [*RF*],[Alta],[O sistema deve permitir: Registar convocatórias feitas por treinadores registar estratégias ou observações técnicas por jogo e associar resultados ao treinador responsável],
    [*RF*],[Alta],[O sistema deve permitir registar o tipo de vínculo contratual de cada membro da equipa técnica],
    [*RF*],[Alta],[O sistema deve permitir registar valores de remuneração ou subsídios associados],
    [*RF*],[Alta],[O sistema deve permitir gerar relatórios de custos associados à equipa técnica por período temporal],
    
  ), caption: [Requisitos funcionais de Gestão da equipa técnica \#2],)
==== Sócios
#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RF*],[Alta],[O sistema deve permitir registar um novo sócio, incluindo nome, data de nascimento, contacto, número de identificação e morada],
    [*RF*],[Alta],[O sistema deve atribuir automaticamente um número único de sócio],
    [*RF*],[Alta],[O sistema deve permitir editar os dados de um sócio existente],
    [*RF*],[Alta],[O sistema deve permitir desativar um sócio, mantendo o histórico financeiro e administrativo],
    [*RF*],[Alta],[O sistema deve permitir consultar a lista de sócios ativos e inativos],
    [*RF*],[Alta],[O sistema deve permitir definir categorias de sócios (ex: efetivo, atleta, honorário, benemérito)],
    [*RF*],[Alta],[O sistema deve permitir definir o valor da quota por categoria de sócio],
    [*RF*],[Alta],[O sistema deve permitir gerar automaticamente quotas periódicas (mensais, trimestrais ou anuais)],
    [*RF*],[Alta],[O sistema deve permitir registar pagamentos efetuados pelos sócios],
    [*RF*],[Alta],[O sistema deve permitir consultar o estado de pagamento (regularizado ou em dívida)],
    [*RF*],[Alta],[O sistema deve permitir calcular automaticamente valores em atraso],
    [*RF*],[Alta],[O sistema deve permitir registar direitos ou benefícios associados a cada categoria de sócio],
    [*RF*],[Alta],[O sistema deve permitir verificar se um sócio tem direito a benefícios específicos (ex: descontos, acesso a eventos)],
    [*RF*],[Média],[O sistema deve permitir associar um sócio a um ou mais atletas (ex: encarregado de educação)],
    
    
  ), caption: [Requisitos funcionais de Gestão dos sócios \#1],)

#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RF*],[Alta],[O sistema deve permitir consultar os atletas associados a cada sócio],
    [*RF*],[Alta],[O sistema deve permitir associar a responsabilidade financeira do atleta ao sócio correspondente],
    [*RF*],[Alta],[O sistema deve permitir suspender um sócio por incumprimento financeiro],
    [*RF*],[Alta],[O sistema deve impedir o acesso a benefícios quando o sócio estiver suspenso],
    [*RF*],[Alta],[O sistema deve permitir reativar automaticamente o sócio após regularização da dívida],
    [*RF*],[Baixa],[O sistema deve permitir gerar relatórios de sócios por categoria],
    [*RF*],[Média],[O sistema deve permitir gerar relatórios de quotas em atraso],
    [*RF*],[Média],[O sistema deve permitir gerar relatórios de receitas provenientes de quotas],
    
  ), caption: [Requisitos funcionais de Gestão dos sócios \#2],)
  


=== Não funcionais //: How the system will do it

  ==== Usabilidade//: How it interacts with humans.
#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RNF*],[Alta],[O sistema deve apresentar uma interface gráfica intuitiva e consistente entre módulos],
    [*RNF*],[Alta],[As principais funcionalidades (registar atleta, marcar presença, registar pagamento) devem estar acessíveis em no máximo 3 interações],
    [*RNF*],[Alta],[O sistema deve fornecer mensagens de erro claras e descritivas],
    [*RNF*],[Alta],[As operações mais frequentes (registar atleta, marcar presenças, registar pagamento) devem ser acessíveis a partir do menu principal],
    [*RNF*],[Alta],[Os erros de validação em formulários devem ser apresentados junto ao campo correspondente],
    
  ), caption: [Requisitos não funcionais de Usabilidade],)
  ==== Performance//: Speed, volume, capacity.
#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RNF*],[Alta],[O sistema deve responder a qualquer operação de consulta em menos de 3 segundos, para uma base de dados com até 10.000 atletas registados],
    [*RNF*],[Alta],[O sistema deve suportar, no mínimo, 50 utilizadores autenticados em simultâneo sem degradação significativa de desempenho],
    [*RNF*],[Média],[A geração de relatórios não deve exceder 10 segundos para períodos até uma época desportiva completa],
    
  ), caption: [Requisitos não funcionais de Desempenho],)
  
  ==== Security//: Access control and data protection.
  
#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RNF*],[Alta],[O sistema deve exigir autenticação para acesso a qualquer funcionalidade interna],
    [*RNF*],[Alta],[As palavras-passe devem ser armazenadas de forma cifrada (hash seguro)],
    [*RNF*],[Alta],[O sistema deve implementar controlo de acessos baseado em perfis (RBAC)],
    [*RNF*],[Alta],[O sistema deve registar logs de operações críticas (alterações financeiras, eliminações, alterações de resultados)],
    [*RNF*],[Alta],[O sistema deve garantir conformidade com o RGPD no tratamento de dados pessoais],
    [*RNF*],[Alta],[O sistema deve permitir anonimizar ou eliminar dados pessoais mediante pedido do titular],
    [*RNF*],[Alta],[O sistema deve limitar o acesso a dados pessoais apenas a utilizadores autorizados],
    
  ), caption: [Requisitos não funcionais de Segurança],)
  
  ==== Interfaces//: How it talks to other systems.
  
#figure(
  table(
    columns: 3 * (1fr,),
    fill: (x,y) => if y == 0 {rgb("cdcdcd")},
    align: horizon,
    [Número],[Prioridade],[Requisito],
    [*RNF*],[Alta],[A interface deve garantir contraste adequado entre texto e fundo para assegurar legibilidade],
    [*RNF*],[Alta],[Os elementos interativos devem possuir dimensão adequada para utilização em dispositivos táteis],
    [*RNF*],[Média],[A interface deve adaptar-se automaticamente a diferentes resoluções de ecrã],
    [*RNF*],[Média],[O sistema deve manter funcionalidade completa em dispositivos desktop e tablets],
    [*RNF*],[Alta],[A interface deve apresentar apenas informação relevante ao perfil do utilizador autenticado],
    [*RNF*],[Alta],[Listagens extensas devem permitir ordenação e filtragem de dados],
    [*RNF*],[Média],[Os relatórios visualizados no sistema devem apresentar estrutura clara com títulos, subtítulos e separação visual adequada],
    [*RNF*],[Alta],[A interface deve manter consistência visual entre todos os módulos do sistema (cores, tipografia, botões e estrutura de navegação)],
    [*RNF*],[Média],[Todos os formulários devem seguir a mesma organização estrutural (rótulos alinhados, campos obrigatórios identificados)],
    [*RNF*],[Alta],[As ações principais (ex: guardar, cancelar, editar, eliminar) devem estar posicionadas de forma consistente em todas as páginas],
    
  ), caption: [Requisitos não funcionais da Interface],)

  #pagebreak()
  
  == Verificação // (How you will prove the requirements are met).