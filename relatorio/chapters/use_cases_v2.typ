== Casos de uso e diagramas UML

Possuindo os requisitos funcionais e não funcionais declarados e aprovados pela
equipa de desenvolvimento, em conjunto com o Sr. Joaquim, é necessário
especificar os casos de uso. Propusemos, então, o seguinte prompt:

#align(center)[
  *Prompt*
]

```
Deves agora proceder a uma extração de casos de uso, apartir dos requisitos, onde deves seguir o método proposto pelo Sr. Professor António Nestor Ribeiro, na sua dissertação de doutoramento.
```

O output gerado pelo agente correspondente a este prompt revelou algumas ambiguidades na
especificação dos use cases,(e.g. um use case com gestão de utilizadores, que implica geralmente
operações mais atómicas como Adição,Remoção, Edição e Procura, i.e. operações CRUD), aspeto que
poderá levar a ser necessário alterar os mesmos. Por esta razão, optamos por propor o seguinte
prompt, que visa impor estas restrições/críticas à solução do agente. 

#align(center)[
  *Prompt*
]

```
Não. Existe ambiguidades na especificação dos use cases, porque o use case deve definir o comportamento de um use case e deve ser atómico, i.e. deve especificar apenas um comportamento, com fluxos alternativos e fluxos de exceção, quando existem. Não deve ser especificado um use case gestão, com multiplos fluxos alternativos para cada operação do CRUD, dado que isso introduz complexidade desnecessária e não segue o modelo proposto pelo Professor Nestor. Refaz a extração e especificação dos use cases para estes pressupostos.
```

#align(center)[
  *Output*
]

#let uc_counter = counter("uc_counter")

#let use_case(
  // id: "",
  nome: "",
  atores: "",
  descricao: "",
  precond: [],
  fluxo_normal: [],
  fluxos_alt: [],
  fluxos_exc:[],
  postcond: [],
) = {

  uc_counter.step()
  
  block(
    stroke: (left: 3pt + rgb("#1a3a5c")),
    inset: (left: 10pt, top: 6pt, bottom: 6pt, right: 6pt),
    width: 100%,
    breakable: false
  )[
    #grid(
      columns: (auto, 1fr),
      gutter: 4pt,
      // [*ID:*], [#id],
      [*ID:*], [UC#context uc_counter.display()],
      [*Nome:*], [*#nome*],
      [*Atores:*], [#atores],
      [*Descrição:*], [#descricao],
    )
    #v(4pt)
    #if precond != [] [
      *Pré-condições:* #precond
    ]
    #if fluxo_normal != [] [
      \ *Fluxo Normal:*
      #fluxo_normal
    ]
    #if fluxos_alt != [] [
      *Fluxos Alternativos*\
      #fluxos_alt
    ]
    #if fluxos_exc != [] [
      *Fluxos Exceção:*\
      #fluxos_exc
    ]
    #if postcond != [] [
      *Pós-condições:* #postcond
    ]
  ]
  v(0.8em)
}

// // ── Módulo 1 — Autenticação e Perfis ───────────────────────────────────────

// === UC01 — Autenticar e Gerir Acessos



// #use_case(
//   // // id: "UC01",
//   nome: "Autenticar e Gerir Acessos",
//   atores: "Administrador, Treinador, Atleta, Sócio",
//   descricao: "Qualquer utilizador autenticado acede ao sistema com credenciais válidas. O administrador pode criar, editar e atribuir níveis de acesso (RBAC) a outros utilizadores, bem como repor passwords.",
//   precond: [O utilizador possui uma conta ativa no sistema.],
//   fluxo_normal: [
//     + O utilizador acede à página de login e introduz username e password.
//     + O sistema valida as credenciais.
//     + O sistema redireciona o Ator para o menu principal.
//   ],
//   fluxos_alt: [
//     - *[2a] Credenciais inválidas:* O sistema apresenta erro; após 5 tentativas bloqueia temporariamente a conta.
//     - *[2b] Conta inativa:* O sistema informa a suspensão e indica contacto com o administrador.
//   ],
//   fluxos_exc: [

//     - *[3a] Tentativa de rebaixar o único administrador:* O sistema impede a operação.
//   ],
//   postcond: [O utilizador está autenticado no painel do seu perfil, ou as permissões foram atualizadas pelo administrador.],
// )

// // ── Módulo 2 — Gestão de Atletas ───────────────────────────────────────────

// === UC02 — Gerir Atleta

// #use_case(
//   // id: "UC02",
//   nome: "Gerir Atleta",
//   atores: "Administrador, Treinador, Atleta (dados próprios)",
//   descricao: "Permite criar, consultar, editar e desativar perfis de atletas no sistema. Os atletas podem apenas editar os seus próprios dados de contacto (telemóvel e morada).",
//   precond: [O utilizador está autenticado com perfil de Administrador ou Treinador.],
//   fluxo_normal: [
//     + O utilizador acede à secção "Atletas".
//     + Para criar: preenche os campos obrigatórios (nome, data de nascimento, CC, telemóvel, modalidade) e submete; o sistema gera credenciais de acesso.
//     + Para editar: seleciona o atleta, altera os campos permitidos e guarda.
//     + Para desativar: seleciona "Desativar" e confirma; o sistema preserva todo o histórico.
//     + O utilizador pode filtrar a lista por estado, modalidade, equipa, escalão ou posição.
//   ],
//   fluxos_alt: [
//     - *[2a] Número de CC duplicado:* O sistema rejeita a criação e alerta para duplicação.
//     - *[4a] Atleta com pagamentos pendentes ou convocatórias futuras:* O sistema avisa antes de confirmar a desativação.
//   ],
//   postcond: [O atleta foi criado, atualizado ou desativado; o histórico é sempre preservado.],
// )

// #pagebreak()
// === UC03 — Gerir Inscrição e Associação a Equipa

// #use_case(
//   // id: "UC03",
//   nome: "Gerir Inscrição e Associação a Equipa",
//   atores: "Administrador, Treinador",
//   descricao: "Regista a inscrição oficial de um atleta numa modalidade/época e associa-o a uma equipa, mantendo o histórico de equipas anteriores.",
//   precond: [O atleta está registado e ativo no sistema.],
//   fluxo_normal: [
//     + O utilizador acede ao perfil do atleta.
//     + Para inscrição: define modalidade, escalão e época; o sistema valida ausência de inscrição duplicada e regista com estado "Ativa".
//     + Para associação a equipa: seleciona a equipa da lista de equipas ativas; o sistema regista a associação e mantém o histórico.
//   ],
//   fluxos_alt: [
//     - *[2a] Inscrição duplicada:* O sistema não permite e apresenta a inscrição existente.
//     - *[3a] Equipa inativa:* Não aparece na lista de seleção.
//   ],
//   postcond: [A inscrição está ativa e o atleta está associado à equipa selecionada.],
// )

// === UC04 — Gerir Documentação Médica e Alertas de Validade

// #use_case(
//   // id: "UC04",
//   nome: "Gerir Documentação Médica e Alertas de Validade",
//   atores: "Administrador, Treinador, Sistema",
//   descricao: "Regista exames médicos, seguros desportivos e indisponibilidades (lesões) dos atletas. O sistema monitoriza automaticamente as validades e emite alertas visuais (semáforo) e notificações.",
//   precond: [O atleta está registado no sistema.],
//   fluxo_normal: [
//     + O utilizador acede ao perfil do atleta, secção "Documentação / Saúde".
//     + Para documentos: faz upload do comprovativo e define a data de validade; o sistema calcula e apresenta o estado: verde (válido), amarelo (≤ 15 dias), vermelho (expirado).
//     + Para lesões: preenche descrição, data de início e data prevista de recuperação; o sistema marca o atleta como "Indisponível" e impede convocações.
//     + O sistema executa verificação diária e envia notificação semanal ao administrador com os atletas em situação crítica.
//   ],
//   fluxos_alt: [
//     - *[2a] Data de validade no passado:* O documento é imediatamente marcado como expirado (vermelho).
//     - *[3a] Atleta com lesão já convocado:* O sistema alerta o treinador para remover o atleta da convocatória.
//   ],
//   postcond: [A documentação está registada e monitorizada; o administrador é notificado atempadamente de situações em risco.],
// )

// #pagebreak()

// === UC05 — Avaliar Desempenho e Gerar Relatório do Atleta

// #use_case(
//   // id: "UC05",
//   nome: "Avaliar Desempenho e Gerar Relatório do Atleta",
//   atores: "Administrador, Treinador",
//   descricao: "O treinador regista avaliações técnicas periódicas dos atletas. O administrador ou treinador pode gerar relatórios de desempenho (desportivo ou administrativo) por época, exportáveis em PDF.",
//   precond: [O atleta está ativo e associado a uma equipa do treinador.],
//   fluxo_normal: [
//     + Para avaliação: o treinador acede ao perfil do atleta, seleciona "Nova Avaliação", preenche os indicadores de desempenho e feedback; o sistema regista com data e treinador responsável.
//     + Para relatório: o utilizador seleciona tipo de relatório e período; o sistema compila os dados e disponibiliza exportação em PDF.
//   ],
//   fluxos_alt: [
//     - *[2a] Sem dados suficientes para o período:* O sistema informa a ausência de dados.
//   ],
//   postcond: [A avaliação está registada no histórico do atleta ou o relatório está gerado e disponível para exportação.],
// )

// === UC06 — Gerir Quotas e Pagamentos do Atleta

// #use_case(
//   // id: "UC06",
//   nome: "Gerir Quotas e Pagamentos do Atleta",
//   atores: "Administrador",
//   descricao: "O administrador regista e acompanha as quotas e pagamentos associados a um atleta, mantendo o estado financeiro atualizado.",
//   precond: [O atleta está registado e ativo.],
//   fluxo_normal: [
//     + O administrador acede ao perfil do atleta, secção "Financeiro".
//     + O administrador regista uma nova quota ou seleciona uma quota pendente e regista o pagamento com data e montante.
//     + O sistema atualiza o estado financeiro, calculando automaticamente saldos em dívida.
//   ],
//   fluxos_alt: [
//     - *[2a] Pagamento parcial:* O sistema regista o valor pago e mantém o saldo em dívida calculado automaticamente.
//   ],
//   postcond: [O estado financeiro do atleta está atualizado.],
// )


// #pagebreak()
// // ── Módulo 3 — Planeamento e Competições ───────────────────────────────────

// === UC07 — Gerir Treinos e Planos de Treino

// #use_case(
//   // id: "UC07",
//   nome: "Gerir Treinos e Planos de Treino",
//   atores: "Treinador, Administrador",
//   descricao: "O treinador cria, edita, cancela treinos e define planos de treino associáveis a sessões futuras. Qualquer alteração ou cancelamento notifica automaticamente os atletas.",
//   precond: [O treinador está autenticado. Existe pelo menos uma instalação disponível.],
//   fluxo_normal: [
//     + Para criar: o treinador preenche equipa, data, hora de início/fim e instalação; o sistema verifica disponibilidade e notifica os atletas.
//     + Para editar ou cancelar: o treinador seleciona o evento, efetua as alterações ou confirma o cancelamento; o sistema notifica imediatamente todos os atletas envolvidos.
//     + Para plano de treino: o treinador cria um plano com nome, objetivos e exercícios, associável a treinos futuros.
//   ],
//   fluxos_alt: [
//     - *[1a] Instalação indisponível ou em manutenção:* O sistema alerta e sugere alternativas.
//     - *[1b] Conflito de horário:* O sistema alerta para o conflito existente.
//   ],
//   postcond: [O treino está agendado, alterado ou cancelado; os atletas são sempre notificados em tempo real.],
// )

// === UC08 — Criar e Gerir Convocatória

// #use_case(
//   // id: "UC08",
//   nome: "Criar e Gerir Convocatória",
//   atores: "Treinador",
//   descricao: "O treinador cria uma convocatória para um jogo ou competição, selecionando apenas atletas elegíveis. O sistema pode sugerir atletas com base na assiduidade recente.",
//   precond: [Existe um jogo/competição agendado. O treinador está autenticado.],
//   fluxo_normal: [
//     + O treinador acede ao jogo no calendário e seleciona "Criar Convocatória".
//     + O sistema apresenta a lista de atletas elegíveis (inscrição ativa, documentos válidos, sem lesão ativa).
//     + Opcionalmente, o sistema sugere atletas com base na assiduidade dos últimos treinos.
//     + O treinador seleciona os atletas e confirma; o sistema envia notificação a solicitar confirmação de presença.
//   ],
//   fluxos_alt: [
//     - *[2a] Atleta com documentos expirados:* O sistema impede a seleção e assinala o motivo.
//     - *[2b] Atleta com lesão ativa:* O atleta não aparece na lista de seleção.
//   ],
//   postcond: [A convocatória está criada; os atletas convocados recebem notificação para confirmar presença.],
// )

// #pagebreak()
// === UC09 — Confirmar Presença em Evento

// #use_case(
//   // id: "UC09",
//   nome: "Confirmar Presença em Evento",
//   atores: "Atleta",
//   descricao: "O atleta convocado confirma ou declina a sua presença num treino ou jogo através de uma interface binária simples, visível em tempo real pelo treinador.",
//   precond: [O atleta está convocado para um evento ativo. O atleta está autenticado.],
//   fluxo_normal: [
//     + O atleta recebe notificação ou acede ao calendário.
//     + O sistema apresenta os botões "Vou" / "Não Vou" para o evento em questão.
//     + O atleta seleciona a sua resposta.
//     + O sistema regista a resposta e atualiza em tempo real o painel do treinador.
//   ],
//   fluxos_alt: [
//     - *[3a] Atleta altera a resposta antes do evento:* O sistema permite atualizar a resposta até ao momento do evento.
//   ],
//   postcond: [A resposta do atleta está registada e imediatamente visível para o treinador.],
// )

// === UC10 — Registar Presenças e Consultar Assiduidade

// #use_case(
//   // id: "UC10",
//   nome: "Registar Presenças e Consultar Assiduidade",
//   atores: "Treinador, Administrador",
//   descricao: "O treinador regista rapidamente presenças/ausências em treinos. O administrador ou treinador pode consultar o histórico de assiduidade e gerar relatórios mensais.",
//   precond: [O treino existe no sistema e já ocorreu ou está em curso.],
//   fluxo_normal: [
//     + O treinador acede ao treino no calendário e marca presença (✓) ou ausência (✗) para cada atleta, com possibilidade de adicionar nota de justificação.
//     + O sistema guarda o registo no histórico de assiduidade de cada atleta.
//     + Para consulta: o utilizador filtra por atleta, equipa ou período; o sistema apresenta percentagem de comparência e permite gerar relatório mensal.
//   ],
//   fluxos_alt: [],
//   postcond: [O registo de presenças está guardado e o relatório de assiduidade está disponível para análise.],
// )

// === UC11 — Registar Resultado de Competição

// #use_case(
//   // id: "UC11",
//   nome: "Registar Resultado de Competição",
//   atores: "Treinador, Administrador",
//   descricao: "Após um jogo ou competição, o treinador regista o resultado coletivo e os resultados individuais dos atletas participantes.",
//   precond: [A competição existe no sistema e já ocorreu.],
//   fluxo_normal: [
//     + O treinador acede à competição no calendário.
//     + O treinador regista o resultado coletivo (ex: marcador final) e os resultados individuais por atleta (ex: golos, pontos, tempos).
//     + O sistema guarda os dados associados ao treinador responsável.
//   ],
//   fluxos_alt: [],
//   postcond: [O resultado está registado no histórico da competição e dos atletas participantes.],
// )

// #pagebreak()

// === UC12 — Enviar Notificação de Emergência

// #use_case(
//   // id: "UC12",
//   nome: "Enviar Notificação de Emergência",
//   atores: "Treinador, Administrador",
//   descricao: "O treinador ou administrador envia uma notificação urgente (ex: cancelamento por chuva) a todos os atletas associados a um evento específico.",
//   precond: [O utilizador está autenticado. Existe pelo menos um evento ativo.],
//   fluxo_normal: [
//     + O utilizador acede à funcionalidade "Notificação Flash" e seleciona o evento afetado.
//     + O utilizador redige a mensagem de urgência e confirma o envio.
//     + O sistema envia notificação push para todos os atletas do evento e regista o envio com data e hora.
//   ],
//   fluxos_alt: [],
//   postcond: [Todos os atletas relevantes recebem a notificação em tempo real.],
// )

// // ── Módulo 4 — Gestão de Instalações ───────────────────────────────────────

// === UC13 — Gerir Instalações

// #use_case(
//   // id: "UC13",
//   nome: "Gerir Instalações",
//   atores: "Administrador",
//   descricao: "O administrador cria, edita, altera o estado (Disponível, Em Manutenção, Indisponível) e desativa instalações desportivas, registando custos de manutenção quando aplicável.",
//   precond: [O administrador está autenticado.],
//   fluxo_normal: [
//     + Para criar: o administrador preenche designação, tipo, localização, capacidade e modalidades compatíveis; o sistema regista com estado "Disponível".
//     + Para editar: o administrador altera os campos pretendidos e guarda.
//     + Para alterar estado: seleciona o novo estado; em manutenção, regista datas e custos; o sistema bloqueia novas reservas no período de indisponibilidade.
//     + Para desativar: o administrador confirma; o sistema preserva o histórico de utilizações.
//   ],
//   fluxos_alt: [
//     - *[4a] Instalação com reservas futuras ativas ao desativar:* O sistema alerta e pede confirmação.
//   ],
//   postcond: [A instalação está criada, atualizada ou desativada com histórico preservado.],
// )

// === UC14 — Reservar e Cancelar Instalação

// #use_case(
//   // id: "UC14",
//   nome: "Reservar e Cancelar Instalação",
//   atores: "Treinador, Administrador",
//   descricao: "O treinador ou administrador reserva uma instalação para um evento num período específico, ou cancela uma reserva existente, libertando o período para novas reservas.",
//   precond: [A instalação existe com estado "Disponível". O utilizador está autenticado.],
//   fluxo_normal: [
//     + Para reservar: o utilizador seleciona a instalação, data e intervalo de tempo; o sistema verifica ausência de conflitos e regista a reserva.
//     + Para cancelar: o utilizador localiza a reserva, seleciona "Cancelar" e confirma; o sistema liberta o período.
//   ],
//   fluxos_alt: [
//     - *[1a] Conflito de reserva:* O sistema impede e apresenta o horário disponível mais próximo.
//     - *[1b] Instalação indisponível ou em manutenção:* O sistema impede a reserva e informa o motivo.
//   ],
//   postcond: [A reserva está registada ou cancelada; a disponibilidade da instalação está atualizada.],
// )

// #pagebreak()

// === UC15 — Gerar Relatórios de Instalações

// #use_case(
//   // id: "UC15",
//   nome: "Gerar Relatórios de Instalações",
//   atores: "Administrador",
//   descricao: "Gera relatórios de ocupação, custos de manutenção e taxa de utilização das instalações por período temporal, com exportação em PDF.",
//   precond: [Existem registos de reservas e/ou manutenções no sistema.],
//   fluxo_normal: [
//     + O administrador acede a "Relatórios de Instalações", seleciona o tipo (ocupação, custos, comparativo) e o período.
//     + O sistema gera o relatório e disponibiliza a exportação em PDF.
//   ],
//   fluxos_alt: [],
//   postcond: [O relatório está disponível para análise e exportação.],
// )

// // ── Módulo 5 — Gestão da Equipa Técnica ────────────────────────────────────

// === UC16 — Gerir Equipa Técnica
// #use_case(
//   // id: "UC16",
//   nome: "Gerir Equipa Técnica",
//   atores: "Administrador",
//   descricao: "O administrador regista, associa a equipas/escalões, ativa/desativa membros da equipa técnica e gera relatórios de desempenho e custos.",
//   precond: [O administrador está autenticado.],
//   fluxo_normal: [
//     + Para registar: o administrador preenche nome, contacto, função, certificações e vínculo contratual; o sistema cria credenciais com perfil "Treinador".
//     + Para associar a equipa: define o papel (treinador principal, adjunto, etc.); o sistema valida que não existem dois treinadores principais ativos na mesma equipa.
//     + Para ativar/desativar: o administrador confirma a operação; o histórico é sempre preservado.
//     + Para relatórios: o sistema apresenta estatísticas de desempenho das equipas e custos de remuneração por período, exportáveis em PDF.
//   ],
//   fluxos_alt: [
//     - *[2a] Dois treinadores principais na mesma equipa:* O sistema impede a operação e alerta o administrador.
//   ],
//   postcond: [O membro técnico está registado, associado, com estado atualizado e relatórios disponíveis.],
// )

// // ── Módulo 6 — Gestão de Sócios ─────────────────────────────────────────────

// === UC17 — Gerir Sócios e Categorias

// #use_case(
//   // id: "UC17",
//   nome: "Gerir Sócios e Categorias",
//   atores: "Administrador",
//   descricao: "O administrador cria, edita e desativa sócios com atribuição automática de número único, e configura as categorias com respetivos valores de quota e benefícios.",
//   precond: [O administrador está autenticado.],
//   fluxo_normal: [
//     + Para criar sócio: preenche nome, data de nascimento, contacto, número de identificação, morada e categoria; o sistema atribui automaticamente número único de sócio.
//     + Para editar: altera os campos pretendidos e guarda.
//     + Para desativar: confirma a operação; o sistema preserva o histórico.
//     + Para categorias: cria ou edita categoria com nome, valor de quota, periodicidade (mensal/trimestral/anual) e benefícios associados.
//   ],
//   fluxos_alt: [
//     - *[1a] Número de identificação duplicado:* O sistema rejeita a criação e alerta para a duplicação.
//   ],
//   postcond: [O sócio está criado/atualizado/desativado e as categorias estão configuradas.],
// )

// === UC18 — Gerir Quotas e Estado Financeiro de Sócios

// #use_case(
//   // id: "UC18",
//   nome: "Gerir Quotas e Estado Financeiro de Sócios",
//   atores: "Administrador, Sistema, Sócio (consulta própria)",
//   descricao: "Regista pagamentos de quotas, consulta o estado financeiro e suspende/reativa sócios por incumprimento. A suspensão pode ser automática (pelo sistema) ou manual.",
//   precond: [O sócio existe e tem quotas geradas.],
//   fluxo_normal: [
//     + Para pagamento: o administrador seleciona a quota pendente, regista data e montante; o sistema atualiza o estado e recalcula saldos em dívida.
//     + Se a dívida for totalmente liquidada e o sócio estiver suspenso, o sistema reativa-o automaticamente.
//     + Para suspensão: o sistema deteta quotas em atraso e suspende automaticamente o sócio, bloqueando benefícios e notificando-o; ou o administrador suspende manualmente.
//     + Para consulta: o utilizador acede ao perfil e visualiza o histórico de quotas pagas, pendentes e valores em atraso.
//   ],
//   fluxos_alt: [
//     - *[1a] Pagamento parcial:* O sistema regista o valor pago e mantém o saldo em dívida calculado.
//   ],
//   postcond: [O estado financeiro do sócio está atualizado; suspensão ou reativação aplicadas conforme necessário.],
// )

// // ── Módulo 7 — Logística de Transporte ─────────────────────────────────────

// === UC19 — Gerir Logística de Transporte (Boleias)

// #use_case(
//   // id: "UC19",
//   nome: "Gerir Logística de Transporte (Boleias)",
//   atores: "Atleta, Treinador, Administrador",
//   descricao: "Coordena o transporte para jogos fora: utilizadores registam viaturas disponíveis, atletas reservam lugares, e o treinador consulta ou exporta a lista de passageiros por viatura.",
//   precond: [Existe um jogo fora agendado. Os utilizadores estão autenticados.],
//   fluxo_normal: [
//     + Para oferecer boleia: o utilizador seleciona "Oferecer Boleia", preenche marca/modelo e número de lugares disponíveis (excluindo o condutor); o sistema torna os lugares visíveis a todos.
//     + Para reservar lugar: o atleta seleciona a viatura pretendida; o sistema decrementa os lugares disponíveis, confirma a reserva ao atleta e notifica o condutor.
//     + Para consultar/exportar: o treinador ou administrador acede à lista de passageiros por viatura e pode exportar em PDF.
//   ],
//   fluxos_alt: [
//     - *[2a] Sem lugares disponíveis:* O sistema informa o atleta e sugere aguardar nova viatura.
//     - *[2b] Atleta já tem lugar reservado:* O sistema impede nova reserva e apresenta a reserva atual.
//   ],
//   postcond: [As viaturas e reservas estão registadas; a lista de passageiros está disponível e atualizada em tempo real.],
// )


// #pagebreak()
// // ── Módulo 8 — Dashboard e Relatórios ──────────────────────────────────────

// === UC20 — Consultar Dashboard e Exportar Documentos

// #use_case(
//   // id: "UC20",
//   nome: "Consultar Dashboard e Exportar Documentos",
//   atores: "Administrador, Treinador",
//   descricao: "O utilizador acede ao painel principal com as métricas mais relevantes do seu perfil e pode exportar documentos chave (lista de convocados, relatórios) em PDF.",
//   precond: [O utilizador está autenticado.],
//   fluxo_normal: [
//     + O sistema apresenta o dashboard personalizado após login:
//       - *Administrador:* atletas ativos, sócios em dívida, documentos a expirar (semáforo), próximos eventos e alertas críticos.
//       - *Treinador:* próximos treinos/jogos, confirmações de presença recebidas, atletas com documentação em risco.
//     + Para exportar lista de convocados: o utilizador acede à convocatória, seleciona "Exportar PDF"; o sistema gera ficheiro com nome dos convocados, número de CC e dados do jogo, disponível para download imediato.
//   ],
//   fluxos_alt: [],
//   postcond: [O utilizador tem visão global atualizada do clube e os documentos estão disponíveis para impressão ou distribuição.],
// )


// Após uma análise da especificação dos use cases, entendemos ser necessária uma reformulação dos mesmos,
// dado que algumas especificações como o UC2, onde existem múltiplas ações para o mesmo espaço.

// Com isso, definimos o seguinte prompt para o qual obtivemos o respetivo output

// #align(center)[
//   *Prompt*
// ]


// ```
// As especificações destes use cases possuem ambiguidades, i.e. existem várias ações distintas descritas para o mesmo passo que poderia ser descritas em vários, permitindo um controlo do fluxo de ações mais fino.

// Pretendemos seguir o modelo e a forma proposta pelo Prof. António Nestor Ribeiro, do Departamento Informático da Universidade do Minho.

// Reformula as especificações. Não removas nenhum use case. Deves especificar todos os use cases segundo a metodologia pretendida.

// Para formatar o texto, usa a minha estrutura para typst.
// ```

// #align(center)[
//   *Output*
// ]



// Para cumprir com a metodologia do Prof. António Nestor Ribeiro (U. Minho), é necessário decompor os fluxos em passos atómicos de interação **Ator-Sistema**. Evitamos passos "amontoados" (ex: "preenche, valida e submete") e focamos na separação clara de responsabilidades, garantindo que cada passo descreva uma única ação ou resposta.

// === Módulo 1 — Acesso e Segurança

// #uc_counter.update(0)

// // #use_case(
// // // id: "UC01",
// // nome: "Autenticar e Gerir Acessos",
// // atores: "Administrador, Treinador, Atleta, Sócio",
// // descricao: "Permite o acesso controlado ao sistema e a gestão centralizada de permissões pelo Administrador.",
// // precond: [O utilizador possui conta ativa.],
// // fluxo_normal: [
// // + O utilizador solicita acesso ao sistema.
// // + O sistema solicita credenciais (username/password).
// // + O utilizador introduz as credenciais.
// // + O sistema valida a identidade e o nível de acesso (RBAC).
// // + O sistema apresenta o Dashboard correspondente ao perfil.
// // + (Opcional) O Administrador solicita a lista de utilizadores.
// // + O sistema lista os utilizadores e respetivos perfis.
// // + O Administrador altera o perfil ou repõe a password de um utilizador.
// // + O sistema confirma a atualização das permissões.
// // ],
// // fluxos_alt: [
// // - *[4a] Credenciais inválidas:* O sistema informa o erro; ao fim de 5 tentativas bloqueia a conta.
// // - *[4b] Conta suspensa:* O sistema informa que o acesso está vedado e termina a sessão.
// // - *[6a] O Adminstrador não solicita a lista de utilizadores:* Volta a *7.*
// // ],
// // postcond: [Utilizador autenticado ou permissões atualizadas.],
// // )
  
// #use_case(
// // id: "UC01",
// nome: "Autenticar",
// atores: "Administrador, Treinador, Atleta, Sócio",
// descricao: "Permite o acesso controlado ao sistema.",
// precond: [O utilizador possui conta ativa.],
// fluxo_normal: [
// + O utilizador introduz as credenciais.
// + O sistema valida a identidade e o nível de acesso (RBAC).
// ],
// fluxos_exc: [
// - *[4a] Credenciais inválidas:* 
//   + O sistema informa o erro;
// - *[4b] Conta suspensa:* 
//   + O sistema informa que o acesso está vedado e termina a sessão.
// ],
// postcond: [Utilizador autenticado],
// )

// #use_case(
// nome: "Gerir Acessos",
// atores: "Administrador",
// descricao: "Gestão centralizada de permissões pelo Administrador.",
// precond: [O Ator possui conta ativa.],
// fluxo_normal: [
// + O Ator solicita a lista de utilizadores.
// + O sistema lista os utilizadores e respetivos perfis.
// + O Ator seleciona o utilizador e indica as alterações às permissões.
// + O sistema confirma a atualização das permissões.
// ],
// fluxos_exc: [
//   - *[2a] Não existem utilizadores no sistema*
//     + O sistema informa que não existem utilizadores no sistema
//   - *[4a] Alterações não são válidas*
//     + O sistema informa que a alteração não é válida.
// ],
// postcond: [],
// )

// === Módulo 2 — Gestão de Atletas

// #use_case(
// // id: "UC02",
// nome: "Inscrever Atleta",
// atores: "Administrador, Treinador",
// descricao: "Gestão do ciclo de vida do perfil do atleta",
// precond: [Ator autenticado.],
// fluxo_normal: [
// + O Ator solicita a criação de um novo perfil.
// + O sistema apresenta formulário de dados obrigatórios.
// + O Ator introduz dados (Nome, CC, Nascimento, Contacto).
// + O sistema valida a unicidade do CC e guarda o perfil.
// + O sistema gera automaticamente credenciais de acesso para o atleta.
// ],
// fluxos_exc: [
// - *[5a] CC duplicado:* O sistema informa o erro e solicita correção.
// ],
// postcond: [Perfil do atleta criado.],
// )

// #use_case(
//   nome:"Editar Atleta",
//   atores:"Administrador, Treinador, Atleta",
//   descricao: "Altera as informações relativas a um atleta inscrito",
//   precond: [Ator autenticado; atleta registado e ativo],
//   fluxo_normal: [
//     + O Ator solicita a edição das informações do seu perfil
//     + O sistema lista as informações para as quais permite edição
//     + O Ator indica as informações que pretende atualizar
//     + O sistema valida as informações
//     + O sistema grava as alterações
//   ],
//   fluxos_alt: [
//     - *[1a] Ator é Administrador ou Treinador e pretende alterar outro utilizador*
//       + O Ator indica o utilizador que pretende editar
//       + Volta a 2.
//   ],
//   fluxos_exc: [
//     - *[1aa] Ator não tem permissão para alterar o utilizador*
//       + O sistema informa que não existe permissão para alterar as informações.
//   ]
// )

// #use_case(
// // id: "UC03",
// nome: "Gerir Inscrição e Associação a Equipa",
// atores: "Administrador, Treinador",
// descricao: "Vincula o atleta a uma modalidade e equipa específica para a época corrente.",
// precond: [Atleta registado e ativo.],
// fluxo_normal: [
// + O Ator seleciona um atleta.
// + O sistema apresenta opções de inscrição.
// + O Ator define a modalidade, escalão e época.
// + O sistema valida se já existe inscrição ativa para o período.
// + O Ator seleciona uma equipa ativa para associar o atleta.
// + O sistema regista a associação e atualiza o histórico de equipas.
// ],
// fluxos_alt: [
// - *[4a] Inscrição duplicada:* O sistema avisa que o atleta já está inscrito na modalidade.
// ],
// postcond: [Atleta inscrito e associado a uma equipa.],
// )

// #use_case(
// // id: "UC04",
// nome: "Gerir Documentação Médica e Saúde",
// atores: "Administrador, Treinador, Sistema",
// descricao: "Monitorização de exames e seguros com sistema de semáforo.",
// precond: [Atleta registado.],
// fluxo_normal: [
// + O Ator acede à área de saúde do atleta.
// + O Ator efetua o upload do documento e introduz a validade.
// + O sistema valida a data e associa o documento.
// + O sistema atualiza o indicador visual: Verde (OK), Amarelo (Aviso), Vermelho (Expirado).
// + (Temporal) O Sistema verifica diariamente as validades.
// + O Sistema emite alertas ao Administrador se houver documentos em 'Vermelho'.
// ],
// fluxos_alt: [
// - *[2a] Registo de Lesão:* O Ator regista início de lesão; o sistema marca atleta como 'Indisponível'.
// ],
// postcond: [Documentação atualizada e estado de saúde monitorizado.],
// )

// #use_case(
// // id: "UC05",
// nome: "Avaliar Desempenho e Relatórios",
// atores: "Administrador, Treinador",
// descricao: "Registo de feedback técnico e geração de dossiers de desempenho.",
// precond: [Atleta associado a equipa.],
// fluxo_normal: [
// + O Ator solicita avaliação de um atleta.
// + O sistema apresenta indicadores técnicos.
// + O Ator preenche a avaliação e feedback.
// + O sistema guarda o registo com timestamp e autoria.
// + O Ator solicita geração de relatório PDF.
// + O sistema compila histórico e disponibiliza o ficheiro.
// ],
// fluxos_alt: [
// - *[6a] Dados insuficientes:* O sistema avisa que não há avaliações no período selecionado.
// ],
// postcond: [Avaliação registada ou relatório gerado.],
// )

// #use_case(
// // id: "UC06",
// nome: "Gerir Quotas e Pagamentos do Atleta",
// atores: "Administrador",
// descricao: "Controlo financeiro individual dos atletas do clube.",
// precond: [Atleta ativo.],
// fluxo_normal: [
// + O Administrador acede à ficha financeira do atleta.
// + O sistema apresenta quotas pendentes e histórico.
// + O Administrador seleciona uma quota e indica o valor pago.
// + O sistema regista a transação e atualiza o saldo devedor.
// ],
// fluxos_alt: [
// - *[4a] Pagamento parcial:* O sistema abate o valor e mantém a quota como 'Pendente'.
// ],
// postcond: [Estado financeiro do atleta atualizado.],
// )

// === Módulo 3 — Planeamento e Competições

// #use_case(
// // id: "UC07",
// nome: "Gerir Treinos e Planos",
// atores: "Treinador, Administrador",
// descricao: "Agendamento de sessões e definição de objetivos técnicos.",
// precond: [Treinador autenticado.],
// fluxo_normal: [
// + O Treinador solicita agendamento de treino.
// + O sistema solicita equipa, data, hora e local.
// + O Treinador introduz os dados.
// + O sistema valida disponibilidade de instalação (UC14).
// + O sistema cria o evento e notifica automaticamente os atletas.
// ],
// fluxos_alt: [
// - *[4a] Conflito:* O sistema informa que a instalação está ocupada.
// - *[5a] Cancelamento:* O Treinador cancela; o sistema envia notificação Push urgente.
// ],
// postcond: [Treino agendado e equipa notificada.],
// )

// #use_case(
// // id: "UC08",
// nome: "Criar e Gerir Convocatória",
// atores: "Treinador",
// descricao: "Seleção de atletas para competição baseada em critérios de elegibilidade.",
// precond: [Jogo agendado.],
// fluxo_normal: [
// + O Treinador seleciona um jogo para convocar.
// + O sistema filtra e apresenta apenas atletas elegíveis (saúde OK, inscrição OK).
// + O Treinador seleciona os atletas da lista.
// + O sistema valida o número mínimo/máximo de convocados.
// + O sistema publica a convocatória e solicita confirmação aos atletas.
// ],
// fluxos_alt: [
// - *[2a] Atleta inelegível:* O sistema oculta ou bloqueia seleção de atletas 'Vermelhos'.
// ],
// postcond: [Convocatória enviada.],
// )

// #use_case(
// // id: "UC09",
// nome: "Confirmar Presença em Evento",
// atores: "Atleta",
// descricao: "Resposta direta do atleta à solicitação de presença.",
// precond: [Convocatória ativa.],
// fluxo_normal: [
// + O Atleta recebe notificação do evento.
// + O sistema apresenta opções 'Vou' / 'Não Vou'.
// + O Atleta seleciona uma opção.
// + O sistema regista a resposta e atualiza o mapa do Treinador.
// ],
// fluxos_alt: [],
// postcond: [Disponibilidade do atleta registada.],
// )

// #use_case(
// // id: "UC10",
// nome: "Registar Presenças e Assiduidade",
// atores: "Treinador",
// descricao: "Controlo de comparência em sessões de treino.",
// precond: [Treino em curso ou terminado.],
// fluxo_normal: [
// + O Treinador abre a folha de presenças do treino.
// + O sistema lista os atletas da equipa.
// + O Treinador marca presença/ausência individualmente.
// + O sistema guarda os dados no histórico de assiduidade.
// ],
// fluxos_alt: [],
// postcond: [Assiduidade registada.],
// )

// #use_case(
// // id: "UC11",
// nome: "Registar Resultado de Competição",
// atores: "Treinador",
// descricao: "Introdução de dados estatísticos de um jogo.",
// precond: [Jogo terminado.],
// fluxo_normal: [
// + O Treinador seleciona o jogo realizado.
// + O sistema solicita resultado final e marcadores.
// + O Treinador introduz os dados coletivos e individuais.
// + O sistema guarda e atualiza estatísticas do atleta/equipa.
// ],
// fluxos_alt: [],
// postcond: [Resultados registados.],
// )

// #use_case(
// // id: "UC12",
// nome: "Enviar Notificação de Emergência",
// atores: "Treinador, Administrador",
// descricao: "Comunicação célere de alterações críticas.",
// precond: [Evento ativo.],
// fluxo_normal: [
// + O Ator acede à 'Notificação Flash'.
// + O Ator seleciona o grupo ou evento alvo.
// + O Ator escreve a mensagem curta.
// + O sistema envia notificação Push imediata para os dispositivos móveis.
// ],
// fluxos_alt: [],
// postcond: [Mensagem entregue.],
// )

// // === Módulo 4 — Gestão de Instalações

// // #use_case(
// // // id: "UC13",
// // nome: "Gerir Instalações",
// // atores: "Administrador",
// // descricao: "Manutenção do inventário de espaços desportivos.",
// // precond: [Administrador autenticado.],
// // fluxo_normal: [
// // + O Administrador solicita lista de instalações.
// // + O sistema apresenta os espaços e respetivos estados.
// // + O Administrador altera o estado para 'Em Manutenção'.
// // + O sistema bloqueia a instalação para novas reservas.
// // ],
// // fluxos_alt: [],
// // postcond: [Estado da instalação atualizado.],
// // )

// // #use_case(
// // // id: "UC14",
// // nome: "Reservar e Cancelar Instalação",
// // atores: "Treinador, Administrador",
// // descricao: "Alocação de recursos físicos para eventos.",
// // precond: [Instalação disponível.],
// // fluxo_normal: [
// // + O Ator seleciona data e hora no calendário da instalação.
// // + O sistema verifica sobreposições.
// // + O sistema confirma a reserva e associa ao evento.
// // ],
// // fluxos_alt: [
// // - *[2a] Ocupado:* O sistema sugere o próximo horário livre.
// // ],
// // postcond: [Reserva efetuada.],
// // )

// // #use_case(
// // // id: "UC15",
// // nome: "Gerar Relatórios de Instalações",
// // atores: "Administrador",
// // descricao: "Análise de utilização e custos de espaços.",
// // precond: [Existência de reservas.],
// // fluxo_normal: [
// // + O Administrador define o período de análise.
// // + O sistema calcula taxas de ocupação e custos de manutenção.
// // + O sistema gera relatório para exportação.
// // ],
// // fluxos_alt: [],
// // postcond: [Relatório gerado.],
// // )

// === Módulo 5, 6 e 7 — Staff, Sócios e Logística

// #use_case(
// // id: "UC16",
// nome: "Gerir Equipa Técnica",
// atores: "Administrador",
// descricao: "Gestão de treinadores e adjuntos.",
// precond: [Administrador autenticado.],
// fluxo_normal: [
// + O Administrador regista novo membro do Staff.
// + O sistema solicita funções e certificações.
// + O Administrador associa o membro a uma equipa técnica.
// + O sistema valida que só existe um Treinador Principal por equipa.
// ],
// fluxos_alt: [],
// postcond: [Staff atualizado.],
// )

// #use_case(
// // id: "UC17",
// nome: "Gerir Sócios e Categorias",
// atores: "Administrador",
// descricao: "Manutenção da base de sócios do clube.",
// precond: [Administrador autenticado.],
// fluxo_normal: [
// + O Administrador cria perfil de sócio.
// + O sistema atribui número de sócio sequencial único.
// + O Administrador define a categoria e periodicidade de quotas.
// + O sistema confirma o registo.
// ],
// fluxos_alt: [],
// postcond: [Sócio registado.],
// )

// #use_case(
// // id: "UC18",
// nome: "Gerir Quotas e Suspensão de Sócios",
// atores: "Administrador, Sistema",
// descricao: "Controlo financeiro e direitos de sócio.",
// precond: [Sócio registado.],
// fluxo_normal: [
// + O Administrador regista pagamento de quota.
// + O sistema atualiza estado para 'Regularizado'.
// + (Temporal) O Sistema verifica quotas em atraso.
// + O Sistema suspende automaticamente sócios com > 3 quotas em dívida.
// ],
// fluxos_alt: [],
// postcond: [Estado do sócio atualizado.],
// )

// #use_case(
// // id: "UC19",
// nome: "Gerir Logística de Transporte (Boleias)",
// atores: "Atleta, Treinador, Administrador",
// descricao: "Coordenação de transporte para jogos fora.",
// precond: [Jogo fora agendado.],
// fluxo_normal: [
// + O Ator regista viatura e lugares disponíveis.
// + O sistema publica a oferta de boleia.
// + O Atleta reserva um lugar disponível.
// + O sistema decrementa contador e notifica o condutor.
// + O Treinador exporta a lista de passageiros por carro.
// ],
// fluxos_alt: [
// - *[3a] Lotado:* O sistema impede nova reserva na viatura.
// ],
// postcond: [Logística de transporte organizada.],
// )

// #use_case(
// // id: "UC20",
// nome: "Consultar Dashboard e Exportar Documentos",
// atores: "Administrador, Treinador",
// descricao: "Visão consolidada e extração de documentos oficiais.",
// precond: [Ator autenticado.],
// fluxo_normal: [
// + O sistema apresenta métricas críticas (docs a expirar, confirmações).
// + O Ator solicita exportação da 'Lista de Convocados'.
// + O sistema gera PDF com dados do jogo e identificação dos atletas.
// ],
// fluxos_alt: [],
// postcond: [Informação consultada ou exportada.],
// )



// Analisando os use cases, o agente não fez uma refaturação como pretendíamos.
// Isto porque as ambiguidades ao nível dos passos foram removidas, mas ainda
// persiste ambiguidade nos use cases


// #align(center)[
//   *Prompt*
// ]

// ```
// Ainda não estão completamente separados. 
// Existem use cases, como o primeiro que tem autenticar e gerir Acessos. Refatura os use cases para serem atómicos e executarem apenas uma coisa.
// I.e. deve existir um use case autenticar, que possuiria os passos seguintes:
// - utilizador insere credenciais
// - sistema valida a identidade e nível de acesso
// - Sistema apresenta a vista correspondente ao utilizador
// Claro, deve ter os respetivos fluxo de exceção e fluxos alternativos, segundo a metodologia do Professor Nestor.
// E deverá existir um use cases gerir acessos, com os respetivos passos e fluxos alternativos e de exceção.
// É provável que esta alteração leve a um aumento dos use cases, devido à separação. 
// Proíbo-te de criares use cases que não provenham da separação de use cases complexos que já existam.
// ```

// #align(center)[
//   *Output*
// ]

// Seguindo a metodologia do Professor António Nestor Ribeiro (U. Minho), cada Caso de Uso (UC) deve focar-se numa única tarefa atómica, com uma separação clara entre as ações do Ator e as respostas do Sistema.

// Aqui tens a refatoração completa dos 20 casos de uso originais, resultando em 26 especificações atómicas e granulares.




// === Módulo 1 — Acesso e Segurança
// #uc_counter.update(0)

// #use_case(
// // id: "UC01",
// nome: "Autenticar",
// atores: "Utilizador",
// descricao: "Permite ao utilizador entrar no sistema validando a sua identidade.",
// precond: [O utilizador possui conta ativa.],
// fluxo_normal: [
// + O utilizador insere as credenciais.
// + O sistema valida a identidade e o nível de acesso.
// + O sistema apresenta a vista correspondente ao perfil do utilizador.
// ],
// fluxos_exc: [
// - *[2a] Credenciais inválidas*
//   + O sistema informa que as credenciais estão incorretas
// - *[4b] Conta inativa* 
//   + O sistema informa que a conta está inativa.
// ],
// postcond: [O utilizador está autenticado no sistema.],
// )

// #use_case(
// // id: "UC02",
// nome: "Gerir Utilizadores e Acessos",
// atores: "Administrador",
// descricao: "Permite ao administrador controlar permissões e contas de utilizadores.",
// precond: [O Administrador está autenticado.],
// fluxo_normal: [
// + O Administrador seleciona um utilizador.
// + O Administrador altera o nível de acesso (RBAC) ou repõe a password.
// + O sistema confirma a atualização das permissões.
// ],
// fluxos_exc: [
// - *[4a] Remover último administrador*
//   + O sistema impede a operação e emite aviso.
// ],
// postcond: [As permissões do utilizador foram atualizadas.],
// )

// #pagebreak()

// === Módulo 2 — Gestão de Atletas

// #use_case(
// // id: "UC03",
// nome: "Registar Perfil de Atleta",
// atores: "Administrador, Treinador",
// descricao: "Criação de um novo registo de atleta no sistema.",
// precond: [Ator autenticado.],
// fluxo_normal: [
// + O Ator insere os dados obrigatórios (Nome, CC,
//   Nascimento, Contacto).
// + O sistema valida a unicidade do número de CC.
// + O sistema regista o perfil e gera credenciais de acesso iniciais.
// ],
// fluxos_exc: [
// - *[2a] CC Duplicado*
//   + O sistema informa que o atleta já existe.
// ],
// postcond: [Novo perfil de atleta criado.],
// )

// #use_case(
// // id: "UC04",
// nome: "Editar Perfil de Atleta",
// atores: "Administrador, Treinador, Atleta",
// descricao: "Atualização de dados de um atleta existente.",
// precond: [Utilizador autenticado.],
// fluxo_normal: [
// + O Ator indica o utilizador para editar.
// + O sistema apresenta os campos editáveis.
// + O Ator altera os dados necessários.
// + O sistema valida os novos dados.
// + O sistema guarda as alterações no perfil.
// ],
// fluxos_alt: [
// - *[1a] Ator é um atleta:* 
//   + O ator solicita a edição do seu perfil
//   + Volta a 2.
// ],
// fluxos_exc: [
//   - *[2a] Não existem campos editáveis*
//     + Sistema informa que não existem campos editáveis
//   - *[4a] As alterações não são válidas*
//     + Sistema informa que as alterações não são válidas
// ],
// postcond: [Dados do perfil atualizados.],
// )

// #use_case(
// // id: "UC05",
// nome: "Desativar Perfil de Atleta",
// atores: "Administrador, Treinador",
// descricao: "Torna um perfil de atleta inativo preservando o histórico.",
// precond: [Atleta ativo no sistema.],
// fluxo_normal: [
// + O Ator seleciona um atleta para desativar.
// + O sistema solicita confirmação.
// + O Ator confirma a desativação.
// + O sistema altera o estado do atleta para 'Inativo'.
// ],
// fluxos_exc: [
// - *[2a] O atleta já está desativado*
//   + O sistema informa que o atleta já está desativado. 
// ],
// postcond: [Atleta desativado.],
// )

// // #use_case(
// // // id: "UC06",
// // nome: "Inscrever Atleta em Modalidade",
// // atores: "Administrador, Treinador",
// // descricao: "Regista a inscrição oficial do atleta numa modalidade para a época, permitindo que seja convocado.",
// // precond: [Atleta registado e ativo.],
// // fluxo_normal: [
// // + O Ator solicita a inscrição de um atleta.
// // + O sistema solicita a modalidade, escalão e época.
// // + O Ator introduz as definições de inscrição.
// // + O sistema valida a ausência de inscrição duplicada para o período.
// // + O sistema confirma a inscrição ativa.
// // ],
// // fluxos_alt: [
// // - *[4a] Inscrição ativa existente:* O sistema avisa o utilizador e apresenta os dados atuais.
// // ],
// // postcond: [Atleta inscrito na modalidade.],
// // )

// #use_case(
// // id: "UC07",
// nome: "Associar Atleta a Equipa",
// atores: "Administrador, Treinador",
// descricao: "Associa um atleta inscrito a uma equipa específica.",
// precond: [Atleta inscrito na modalidade correspondente.],
// fluxo_normal: [
// + O Ator solicita a associação do atleta a uma equipa.
// + O sistema apresenta as equipas disponíveis.
// + O Ator seleciona a equipa pretendida.
// + O sistema regista a associação e atualiza o histórico.
// ],
// fluxos_alt: [],
// postcond: [Atleta vinculado à equipa.],
// )

// #use_case(
// // id: "UC08",
// nome: "Registar Documentação Médica",
// atores: "Administrador, Treinador",
// descricao: "Upload e registo de validades de exames médicos e seguros.",
// precond: [Atleta ativo.],
// fluxo_normal: [
// + O Ator seleciona a área de documentação do atleta.
// + O Ator efetua o upload do ficheiro e insere a data de validade.
// + O sistema valida a conformidade da data.
// + O sistema atualiza o estado de validade associado ao jogador.
// ],
// fluxos_alt: [
// - *[3a] Data expirada*
//   + O sistema regista o documento mas marca o jogador como
//     impossibilitado de competir.
// ],
// postcond: [Documentação registada e monitorizada.],
// )

// #use_case(
// // id: "UC09",
// nome: "Registar Lesão de Atleta",
// atores: "Treinador, Administrador",
// descricao: "Marcação de um atleta como indisponível por motivos de saúde.",
// precond: [Ator autenticado e Atleta selecionado.],
// fluxo_normal: [
// + O Ator solicita o registo de lesão.
// + O Ator introduz a descrição e data prevista de recuperação.
// + O sistema marca o atleta como 'Indisponível'.
// // + O sistema impede automaticamente a inclusão do atleta em futuras convocatórias.
// ],
// fluxos_alt: [],
// postcond: [Atleta marcado como indisponível.],
// )

// // #use_case(
// // // id: "UC10",
// // nome: "Registar Avaliação de Desempenho",
// // atores: "Treinador",
// // descricao: "Registo de métricas técnicas e feedback sobre um atleta.",
// // precond: [Atleta associado à equipa do treinador.],
// // fluxo_normal: [
// // + O Treinador solicita nova avaliação para o atleta.
// // + O sistema apresenta o formulário de indicadores.
// // + O Treinador preenche os indicadores e guarda.
// // + O sistema arquiva a avaliação no histórico do atleta.
// // ],
// // fluxos_alt: [],
// // postcond: [Avaliação guardada com sucesso.],
// // )

// #use_case(
// // id: "UC11",
// nome: "Gerar Relatório de Desempenho do Atleta",
// atores: "Administrador, Treinador",
// descricao: "Compilação de dados desportivos e administrativos num PDF.",
// precond: [Existem avaliações ou dados de assiduidade registados.],
// fluxo_normal: [
// + O Ator solicita o relatório do atleta para um período.
// + O sistema compila os dados de assiduidade, avaliações e resultados.
// + O sistema disponibiliza o download do ficheiro em formato PDF.
// ],
// fluxos_alt: [
// - *[2a] Sem dados:* O sistema informa que não existem registos para o período.
// ],
// postcond: [Relatório PDF gerado.],
// )

// #use_case(
// // id: "UC12",
// nome: "Registar Pagamento de Atleta",
// atores: "Administrador",
// descricao: "Registo financeiro de recebimento de quotas ou mensalidades de atletas.",
// precond: [Ator autenticado e tem quotas pendentes],
// fluxo_normal: [
// + O Administrador seleciona a quota do atleta.
// + O Administrador insere o montante e data de pagamento.
// + O sistema valida o valor e abate na dívida.
// + O sistema atualiza o saldo financeiro do atleta.
// ],
// fluxos_alt: [],
// postcond: [Estado financeiro atualizado.],
// )

// === Módulo 3 — Planeamento e Competições

// #use_case(
// // id: "UC13",
// nome: "Agendar Treino",
// atores: "Treinador, Administrador",
// descricao: "Criação de uma sessão de treino no calendário.",
// precond: [Instalação disponível.],
// fluxo_normal: [
// + O Ator solicita o agendamento de um treino.
// + O Ator define a equipa, data, hora e local.
// + O sistema valida a disponibilidade da instalação.
// + O sistema cria o evento e notifica os atletas da equipa.
// ],
// fluxos_alt: [
// - *[3a] Conflito:* O sistema informa a ocupação e cancela o agendamento.
// ],
// postcond: [Treino agendado.],
// )

// // #use_case(
// // // id: "UC14",
// // nome: "Criar Plano de Treino",
// // atores: "Treinador",
// // descricao: "Definição técnica de objetivos e exercícios para sessões futuras.",
// // precond: [Treinador autenticado.],
// // fluxo_normal: [
// // + O Treinador solicita a criação de um plano.
// // + O Treinador insere objetivos, exercícios e duração.
// // + O sistema guarda o plano na biblioteca do treinador.
// // ],
// // fluxos_alt: [],
// // postcond: [Plano de treino disponível para associação.],
// // )

// #use_case(
// // id: "UC15",
// nome: "Criar Convocatória",
// atores: "Treinador",
// descricao: "Seleção oficial de atletas para um jogo ou competição.",
// precond: [Jogo agendado no calendário.],
// fluxo_normal: [
// + O Treinador seleciona o jogo pretendido.
// + O sistema apresenta a lista de atletas elegíveis (Saúde OK e Seguro OK).
// + O Treinador seleciona os atletas convocados.
// + O sistema confirma a convocatória e envia pedidos de confirmação.
// ],
// fluxos_alt: [
// - *[2a] Atleta 'Vermelho':* O sistema oculta o atleta da lista de seleção.
// ],
// postcond: [Lista de convocados publicada.],
// )

// #use_case(
// // id: "UC16",
// nome: "Responder a Convocatória",
// atores: "Atleta",
// descricao: "Confirmação ou rejeição de presença num evento.",
// precond: [Atleta convocado para evento ativo.],
// fluxo_normal: [
// + O Atleta acede ao evento.
// + O sistema apresenta os botões 'Vou' e 'Não Vou'.
// + O Atleta seleciona uma opção.
// + O sistema regista a resposta e atualiza o mapa do treinador.
// ],
// fluxos_alt: [],
// postcond: [Estado de presença registado.],
// )

// #use_case(
// // id: "UC17",
// nome: "Registar Presenças em Treino",
// atores: "Treinador",
// descricao: "Marcação rápida de faltas e presenças após a sessão.",
// precond: [Treino iniciado ou concluído.],
// fluxo_normal: [
// + O Treinador abre a lista de chamada do treino.
// + O Treinador marca cada atleta como Presente ou Ausente.
// + O sistema guarda os registos de assiduidade.
// ],
// fluxos_alt: [],
// postcond: [Lista de presenças arquivada.],
// )

// #use_case(
// // id: "UC18",
// nome: "Consultar Histórico de Assiduidade",
// atores: "Treinador, Administrador",
// descricao: "Visualização estatística das presenças de atletas.",
// precond: [Existência de treinos registados.],
// fluxo_normal: [
// + O Ator solicita consulta de assiduidade por equipa/atleta.
// + O sistema apresenta a percentagem de comparência.
// + O sistema detalha faltas justificadas e não justificadas.
// ],
// fluxos_alt: [],
// postcond: [Dados de assiduidade apresentados.],
// )

// #use_case(
// // id: "UC19",
// nome: "Registar Resultado de Competição",
// atores: "Treinador, Administrador",
// descricao: "Registo do marcador e estatísticas individuais pós-jogo.",
// precond: [Jogo realizado.],
// fluxo_normal: [
// + O Ator seleciona o jogo no calendário.
// + O Ator introduz o resultado coletivo e estatísticas (golos/pontos).
// + O sistema guarda os dados na ficha do jogo e dos atletas.
// ],
// fluxos_alt: [],
// postcond: [Resultado desportivo oficializado.],
// )

// #use_case(
// // id: "UC20",
// nome: "Enviar Notificação de Alteração",
// atores: "Treinador, Administrador",
// descricao: "Comunicação de emergência para cancelamentos ou alterações.",
// precond: [Evento ativo.],
// fluxo_normal: [
// + O Ator seleciona a opção 'Notificação Alteração' no evento.
// + O Ator escreve a mensagem de urgência.
// + O sistema envia notificação Push imediata para todos os envolvidos.
// ],
// fluxos_alt: [],
// postcond: [Todos os atletas notificados em tempo real.],
// )

// // === Módulo 4 — Gestão de Instalações

// // #use_case(
// // // id: "UC21",
// // nome: "Registar Instalação",
// // atores: "Administrador",
// // descricao: "Adiciona um novo espaço desportivo ao inventário do clube.",
// // precond: [Administrador autenticado.],
// // fluxo_normal: [
// // + O Administrador solicita registo de nova instalação.
// // + O sistema solicita designação, tipo e capacidade.
// // + O Administrador insere os dados.
// // + O sistema regista a instalação como 'Disponível'.
// // ],
// // fluxos_alt: [],
// // postcond: [Nova instalação registada.],
// // )

// // #use_case(
// // // id: "UC22",
// // nome: "Alterar Estado de Instalação",
// // atores: "Administrador",
// // descricao: "Modifica a disponibilidade de um espaço (ex: Manutenção).",
// // precond: [Instalação existente.],
// // fluxo_normal: [
// // + O Administrador seleciona a instalação.
// // + O Administrador seleciona o novo estado (Em Manutenção / Indisponível).
// // + O sistema atualiza o estado e bloqueia novas reservas no período.
// // ],
// // fluxos_alt: [],
// // postcond: [Estado da instalação atualizado.],
// // )

// // #use_case(
// // // id: "UC23",
// // nome: "Reservar Instalação",
// // atores: "Treinador, Administrador",
// // descricao: "Alocação temporária de um espaço para um evento.",
// // precond: [Instalação 'Disponível'.],
// // fluxo_normal: [
// // + O Ator solicita reserva de espaço.
// // + O Ator define data e intervalo horário.
// // + O sistema valida a inexistência de conflitos.
// // + O sistema confirma a reserva.
// // ],
// // fluxos_alt: [
// // - *[3a] Ocupado:* O sistema informa o conflito e sugere horário livre.
// // ],
// // postcond: [Período de instalação reservado.],
// // )

// // #use_case(
// // // id: "UC24",
// // nome: "Cancelar Reserva de Instalação",
// // atores: "Treinador, Administrador",
// // descricao: "Liberta um espaço anteriormente reservado.",
// // precond: [Reserva existente.],
// // fluxo_normal: [
// // + O Ator seleciona a reserva ativa.
// // + O Ator confirma o cancelamento.
// // + O sistema liberta o horário para novas marcações.
// // ],
// // fluxos_alt: [],
// // postcond: [Reserva anulada.],
// // )

// // #use_case(
// // // id: "UC25",
// // nome: "Gerar Relatórios de Instalações",
// // atores: "Administrador",
// // descricao: "Análise de taxas de ocupação e utilização.",
// // precond: [Existência de reservas passadas.],
// // fluxo_normal: [
// // + O Administrador solicita relatório de utilização.
// // + O sistema calcula métricas de ocupação.
// // + O sistema gera ficheiro PDF para análise.
// // ],
// // fluxos_alt: [],
// // postcond: [Relatório de instalações gerado.],
// // )

// === Módulo 4 — Equipa Técnica

// #use_case(
// // id: "UC26",
// nome: "Registar Membro da Equipa Técnica",
// atores: "Administrador",
// descricao: "Criação de perfil para treinadores ou adjuntos.",
// precond: [Administrador autenticado.],
// fluxo_normal: [
// + O Administrador insere dados do técnico e funções.
// + O sistema valida a exclusividade de treinador principal na equipa.
// + O sistema cria a conta com perfil 'Treinador'.
// ],
// fluxos_alt: [],
// postcond: [Novo membro técnico ativo.],
// )

// === Módulo 5 — Gestão de Sócios

// #use_case(
// // id: "UC27",
// nome: "Registar Sócio",
// atores: "Administrador",
// descricao: "Registo de um novo sócio e atribuição de número único.",
// precond: [Administrador autenticado.],
// fluxo_normal: [
// + O Administrador insere dados do sócio e categoria.
// + O sistema valida a identificação única.
// + O sistema gera o número de sócio sequencial.
// ],
// fluxos_alt: [],
// postcond: [Sócio registado no clube.],
// )

// #use_case(
// // id: "UC28",
// nome: "Gerir Categorias de Sócio",
// atores: "Administrador",
// descricao: "Definição de valores de quotas e benefícios por categoria.",
// precond: [Administrador autenticado.],
// fluxo_normal: [
// + O Administrador solicita edição de categorias.
// + O Administrador altera valores de quotas ou periodicidade.
// + O sistema guarda as definições globais de categoria.
// ],
// fluxos_alt: [],
// postcond: [Tabela de quotas atualizada.],
// )

// #use_case(
// // id: "UC29",
// nome: "Registar Pagamento de Sócio",
// atores: "Administrador",
// descricao: "Recebimento de quotas de sócios.",
// precond: [Sócio ativo.],
// fluxo_normal: [
// + O Administrador seleciona a quota do sócio.
// + O Administrador confirma o pagamento.
// + O sistema atualiza o estado financeiro para 'Regularizado'.
// ],
// fluxos_alt: [],
// postcond: [Quotas de sócio pagas.],
// )

// #use_case(
// // id: "UC30",
// nome: "Consultar Estado Financeiro de Sócio",
// atores: "Administrador, Sócio",
// descricao: "Visualização de dívidas ou pagamentos pendentes de um sócio.",
// precond: [Sócio autenticado ou Administrador.],
// fluxo_normal: [
// + O Ator solicita extrato de quotas.
// + O sistema apresenta histórico de pagamentos e valores em dívida.
// ],
// fluxos_alt: [],
// postcond: [Informação financeira apresentada.],
// )

// === Módulo 6 — Logística

// #use_case(
// // id: "UC31",
// nome: "Oferecer Boleia",
// atores: "Atleta, Treinador, Administrador",
// descricao: "Registo de viatura para transporte em jogos fora.",
// precond: [Jogo fora agendado.],
// fluxo_normal: [
// + O Ator solicita oferecer transporte.
// + O Ator insere marca, modelo e lugares disponíveis.
// + O sistema publica a viatura na lista de logística do jogo.
// ],
// fluxos_alt: [],
// postcond: [Viatura disponível para reserva.],
// )

// #use_case(
// // id: "UC32",
// nome: "Reservar Lugar em Boleia",
// atores: "Atleta, Treinador, Administrador",
// descricao: "Atribuição de passageiro a uma viatura disponível.",
// precond: [Viatura com lugares vagos.],
// fluxo_normal: [
// + O Ator solicita reserva numa viatura da lista.
// + O sistema valida a disponibilidade de lugar.
// + O sistema associa o atleta à viatura e decrementa o contador de lugares.
// ],
// fluxos_exc: [
// - *[2a] Lotação esgotada* 
//   + O sistema informa que já não existem lugares.
// ],
// postcond: [Lugar em viatura assegurado.],
// )

// === Módulo 7 — Utilitários

// #use_case(
// // id: "UC33",
// nome: "Consultar Dashboard",
// atores: "Administrador, Treinador",
// descricao: "Vista global de alertas e métricas críticas do clube.",
// precond: [Utilizador autenticado.],
// fluxo_normal: [
// + O Ator acede à página inicial.
// + O sistema apresenta resumos de documentos a expirar e próximos eventos.
// ],
// fluxos_alt: [],
// postcond: [Utilizador informado sobre o estado atual do clube.],
// )

// #use_case(
// // id: "UC34",
// nome: "Exportar Lista de Convocados (PDF)",
// atores: "Treinador, Administrador",
// descricao: "Geração de documento oficial de convocatória para impressão.",
// precond: [Convocatória realizada (UC15).],
// fluxo_normal: [
// + O Ator solicita exportação da lista de convocados.
// + O sistema gera o documento formatado com Nomes e CCs.
// + O sistema inicia o download do PDF.
// ],
// fluxos_alt: [],
// postcond: [Documento exportado.],
// )


// #figure(
//   image("../images/seguranca&acessos.png"),
//   caption: [Diagrama use case para Acesso e Segurança]
// )

// #figure(
//   image("../images/Gestao_atletas.png"),
//   caption: [Diagrama de use case para Gestão de Atletas]
// )


// #figure(
//   image("../images/Planeamento.png"),
//   caption: [Diagrama de use case para Planeamento e Competições]
// )

// #figure(
//   image("../images/car_polling_uc.png"),
//   caption: [Diagrama de use case para Logística de Boleias (ou Car Polling)]
// )

// #figure(
//   image("../images/utilitarios_uc.png"),
//   caption: [Diagrama de use cases para Utilitários]
// )

#let uc_counter = counter("usecase")

#use_case(
nome: "Autenticar no Sistema",
atores: "Utilizador (Presidente, Treinador, Jogador)",
descricao: "Permite ao utilizador entrar no sistema para aceder às funcionalidades do seu perfil.",
precond: [O utilizador deve possuir uma conta registada.],
fluxo_normal: [
+ O utilizador introduz o contacto telefónico e a palavra-passe.
+ O sistema valida as credenciais.
+ O sistema inicia a sessão e apresenta o ecrã principal correspondente ao perfil.
],
fluxos_exc: [
*[2a] Credenciais Inválidas*
	- O sistema informa que as credenciais estão incorretas.
],
postcond: [O utilizador encontra-se autenticado com as permissões do seu cargo.]
)

#use_case(
nome: "Registar Novo Jogador",
atores: "Presidente",
descricao: "O Presidente adiciona um novo atleta à base de dados oficial do clube.",
precond: [O Presidente deve estar autenticado.],
fluxo_normal: [
+ O Presidente acede ao formulário de registo de jogador.
+ O Presidente preenche os dados (Nome, Data de Nascimento, Posição, Contacto e Emergência).
+ O Presidente submete o registo.
+ O sistema valida a integridade dos dados e guarda o novo registo.
],
fluxos_exc: [
*[4a] Dados Obrigatórios em Falta*
	- O sistema interrompe o registo e destaca os campos vazios.
],
postcond: [O novo jogador consta na lista oficial e pode ser convocado.]
)

#use_case(
nome: "Procurar Jogador",
atores: "Treinador, Presidente",
descricao: "O Treinador ou Presidente procura jogadores inseridos na base de dados oficial do clube.",
precond: [O Utilizador deve estar autenticado],
fluxo_normal: [
+ O Utilizador insere o nome do jogador
+ O O sistema encontra e apresenta as informações do utilizador
],
fluxos_alt: [
  *[1a] O Utilizador insere o ID do jogador*
    - Volta a 2
],
fluxos_exc: [
*[2a] Jogador não existe na base de dados*
	- O sistema informa que o jogador não existe.
],
postcond: [Informações do jogador apresentadas.]
)

#use_case(
    nome: "Editar Utilizador",
    atores: "Utilizador, Presidente",
    descricao: "Permite a um utilizador alterar os seus próprios dados de registo ou, no caso do Presidente, alterar os dados de qualquer outro utilizador do sistema.",
    precond: [O utilizador deve estar autenticado.],
    fluxo_normal: [
        + O utilizador solicita a edição do seu perfil.
        + O sistema apresenta o formulário com os dados atuais (Contacto, Nome, Posição, etc.).
        + O utilizador altera os dados pretendidos.
        + O sistema valida a integridade e guarda as alterações.
    ],
    fluxos_alt: [
        *[1a] Presidente edita perfil de outrem*

            - O Presidente utiliza a funcionalidade de pesquisa (UC Procurar Jogador).

            - O Presidente seleciona a opção "Editar" no perfil do utilizador encontrado.

            - O fluxo segue para o passo 2.
    ],
    fluxos_exc: [
        *[4a] Dados Inválidos*

            - O sistema impede a gravação e sinaliza os campos incorretos.
        *[1b] Tentativa de Acesso Não Autorizado*

            - Se um utilizador (não Presidente) tentar aceder ao formulário de edição de outro utilizador, o sistema bloqueia a ação e informa da falta de permissões.
    ],
    postcond: [Os dados do utilizador são atualizados na base de dados central.]
)

#use_case(
nome: "Efetuar Convocatória",
atores: "Treinador",
descricao: "O Treinador seleciona os atletas para um jogo específico.",
precond: [O jogo deve estar criado no sistema; O Treinador deve estar autenticado.],
fluxo_normal: [
+ O Treinador seleciona o jogo pretendido.
+ O sistema apresenta a lista de jogadores ativos.
+ O Treinador seleciona os jogadores.
+ O Treinador confirma a seleção.
+ O sistema notifica os jogadores selecionados.
],
fluxos_exc: [
*[5a] Nenhum Jogador Selecionado*
	- O sistema impede a finalização e solicita uma seleção.
],
postcond: [A lista de convocados para o jogo é fixada e as notificações são enviadas.]
)

#use_case(
nome: "Responder a Convocatória",
atores: "Jogador",
descricao: "O Jogador informa a sua disponibilidade para um jogo após ser convocado.",
precond: [O Jogador deve ter uma convocatória pendente; O Jogador deve estar autenticado.],
fluxo_normal: [
+ O Jogador acede ao detalhe da convocatória.
+ O Jogador seleciona a opção "Vou" ou "Não Vou".
+ O sistema regista a resposta e a data/hora da mesma.
],
postcond: [A disponibilidade do jogador é atualizada no mapa de jogo do Treinador.]
)

#use_case(
nome: "Disponibilizar Viatura para Boleia",
atores: "Proprietário (Jogador ou Dirigente)",
descricao: "Um utilizador com viatura oferece lugares para transporte de colegas para um jogo.",
precond: [O Jogo deve estar agendado; O Proprietário deve estar autenticado.],
fluxo_normal: [
+ O Proprietário seleciona o jogo para o qual deseja oferecer transporte.
+ O Proprietário indica o número de lugares disponíveis (vagas).
+ O sistema publica a oferta de boleia associada ao jogo.
],
postcond: [A oferta de lugares fica visível para reserva por outros jogadores.]
)

#use_case(
nome: "Reservar Lugar em Viatura",
atores: "Jogador",
descricao: "Um jogador reserva um dos lugares vagos oferecidos por um colega ou dirigente.",
precond: [O Jogador deve estar convocado para o jogo; Devem existir lugares vagos disponíveis.],
fluxo_normal: [
+ O Jogador consulta as viaturas com vagas para o jogo.
+ O Jogador seleciona uma viatura com lugares disponíveis.
+ O sistema regista a reserva e decrementa o contador de vagas da viatura.
],
fluxos_exc: [
*[3a] Vaga Esgotada*
	- Sistema informa que a viatura está cheia.
],
postcond: [O lugar do jogador está garantido na viatura selecionada.]
)

#use_case(
nome: "Registar Presenças em Treino",
atores: "Treinador",
descricao: "O Treinador marca a comparência dos jogadores na sessão de treino realizada.",
precond: [O Treino deve ter ocorrido ou estar a decorrer.],
fluxo_normal: [
+ O Treinador abre a lista de jogadores para o treino específico.
+ O Treinador marca as presenças e as ausências.
+ O Treinador guarda o registo.
],
postcond: [O histórico de assiduidade do plantel é atualizado para fins estatísticos.]
)

#use_case(
nome: "Inativar Utilizador",
atores: "Presidente",
descricao: "O Presidente remove o acesso de um utilizador ao sistema sem apagar o seu histórico.",
precond: [O utilizador alvo deve estar ativo no sistema.],
fluxo_normal: [
+ O Presidente pesquisa o utilizador na lista geral.
+ O Presidente seleciona a opção 'Inativar'.
+ O sistema solicita confirmação.
+ O Presidente confirma.
+ O sistema impede logins futuros para essa conta.
],
postcond: [O utilizador deixa de ter acesso ao sistema, mantendo-se a integridade dos dados históricos.]
)

#use_case(
nome: "Criar Evento",
atores: "Treinador, Presidente",
descricao: "Permite agendar um novo treino ou jogo no calendário do clube.",
precond: [O utilizador deve estar autenticado.],
fluxo_normal: [
+ O utilizador acede à funcionalidade de agendamento.
+ O utilizador define o tipo de evento (Treino ou Jogo).
+ O utilizador insere a data, hora de início e local.
+ O sistema valida a disponibilidade do horário e local.
+ O sistema guarda o evento e publica-o no calendário.
],
fluxos_exc: [
  *[4a] Conflito de Horário*
    - O sistema informa que já existe um evento nesse período e solicita alteração.
],
postcond: [O evento fica disponível para consulta e futuras convocatórias.]
)

#use_case(
	nome: "Editar Evento",
	atores: "Treinador, Presidente",
	descricao: "Permite alterar os detalhes (hora, data ou local) de um evento já agendado.",
	precond: [O evento deve existir no sistema; O utilizador deve estar autenticado.],
	fluxo_normal: [
		+ O utilizador seleciona o evento no calendário.
		+ O utilizador altera os dados pretendidos.
		+ O sistema valida as novas informações.
		+ O sistema guarda as alterações.
		+ O sistema notifica automaticamente os jogadores associados ao evento sobre a mudança.
	],
	fluxos_exc: [
	*[3a] Dados Inválidos*
		-O sistema destaca os erros e impede a gravação.
	],
	postcond: [Os detalhes do evento são atualizados no calendário e os interessados são avisados.]
)

#use_case(
	nome: "Cancelar Evento",
	atores: "Treinador, Presidente",
	descricao: "Permite anular um treino ou jogo previamente agendado.",
	precond: [O evento deve estar marcado no sistema.],
	fluxo_normal: [
		+O utilizador seleciona o evento a cancelar.
		+O utilizador confirma a intenção de cancelamento.
		+O sistema altera o estado do evento para 'Cancelado'.
		+O sistema notifica todos os jogadores convocados ou previstos para o evento.
	],
	postcond: [O evento é removido da lista de atividades ativas.]
)

#use_case(
	nome: "Publicar Comunicado",
	atores: "Presidente",
	descricao: "O Presidente envia uma nota oficial ou aviso importante para todos os membros do clube.",
	precond: [O Presidente deve estar autenticado.],
	fluxo_normal: [
		+ O Presidente redige o título e o corpo do comunicado.
		+ O Presidente confirma a publicação.
		+ O sistema regista o comunicado com a data e hora atuais.
		+ O sistema apresenta o comunicado com destaque na página inicial de todos os utilizadores.
	],
	fluxos_exc: [
	*[1a] Título Vazio*
		- O sistema impede a publicação e solicita a inserção de um título.
	],
	postcond: [A informação oficial fica acessível a todos os utilizadores, reduzindo o ruído do WhatsApp.]
)

#use_case(
	nome: "Ler Comunicado",
	atores: "Utilizador",
	descricao: "O Utilizador pretende ler os últimos comunicados publicados no clube.",
	precond: [O Utilizador deve estar autenticado e existem comunicados.],
	fluxo_normal: [
		+ O Utilizador indica o aviso que pretende ler.
		+ O sistema apresenta o comunicado selecionado.
	],
	fluxos_exc: [
	*[1a] Título Vazio*
		- O sistema impede a publicação e solicita a inserção de um título.
	],
	postcond: [Todas as informações ficam apresentadas ao utilizador.]
)

#use_case(
	nome: "Editar Lugares da Viatura",
	atores: "Proprietário",
	descricao: "Permite ao proprietário ajustar o número de vagas disponíveis na sua viatura para uma deslocação específica.",
	precond: [A oferta de boleia deve estar ativa; O utilizador deve estar autenticado.],
	fluxo_normal: [
		+ O utilizador acede à sua oferta de boleia no jogo selecionado.
		+ O utilizador altera o número total de lugares disponíveis.
		+ O sistema valida se a nova capacidade suporta os jogadores já reservados.
		+ O sistema atualiza o contador de vagas.
	],
	fluxos_exc: [
	*[3a] Capacidade Insuficiente*
		- O sistema informa que o novo número de lugares é inferior ao número de passageiros já confirmados e impede a alteração.
	],
	postcond: [A disponibilidade de transporte é atualizada para o jogo.]
)

#use_case(
	nome: "Cancelar Reserva de Boleia",
	atores: "Jogador",
	descricao: "O Jogador desiste do lugar reservado numa viatura para um jogo fora.",
	precond: [O Jogador deve possuir uma reserva ativa.],
	fluxo_normal: [
		+ O Jogador seleciona a reserva ativa na viatura do colega/dirigente.
		+ O sistema valida se o cancelamento ocorre dentro do limite de tempo permitido (até 2 horas antes da partida).
		+ O Jogador confirma o cancelamento.
		+ O sistema remove a reserva e incrementa uma vaga na viatura.
		+ O sistema notifica o Proprietário da viatura sobre a desistência.
	],
	fluxos_exc: [
	*[2a] Limite de Tempo Excedido*
		- O sistema informa que já não é possível cancelar a reserva via sistema por estar demasiado próximo da hora de partida, sugerindo contacto direto.
	],
	postcond: [O lugar fica novamente vago para outros jogadores e a lista de passageiros é atualizada.]
)

#use_case(
	nome: "Registar Resultado do Jogo",
	atores: "Treinador",
	descricao: "O Treinador introduz o placar final de um jogo terminado.",
	precond: [O jogo deve ter ocorrido.],
	fluxo_normal: [
		+ O Treinador seleciona o jogo terminado.
		+ O Treinador insere o número de golos marcados e sofridos.
		+ O Treinador guarda o resultado.
		+ O sistema atualiza o histórico de rendimento da equipa.
	],
	postcond: [O resultado fica disponível para consulta histórica no "caderno digital".]
)


Após uma análise do output, entendemos que a especificação dos use cases se encontra completa
e concordante com o prévio contexto. Possuem atomicidade suficiente para não ser previsível que
seja necessário voltar a alterar esta base do projeto.

#figure(
  image("../images/uc_access_sec.png"),
)

#figure(
  image("../images/uc_car_polling.png"),
)

#figure(
  image("../images/uc_plan_comm.png"),
)

#figure(
  image("../images/uc_op_desportiva.png"),
)