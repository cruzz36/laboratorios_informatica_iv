# COMPILAÇÃO FINAL DE DIAGRAMAS: S.C. "Os Beirões"
**Projeto:** O Caderno do Quim - Arquitetura de 3 Camadas
**Versão:** Final (vFinal)

---

## ÍNDICE DE DIAGRAMAS
1. **Diagrama de Casos de Uso** (PlantUML)
2. **Subsistema de Gestão de Utilizadores** (Mermaid)
3. **Subsistema de Eventos e Comunicação** (Mermaid)
4. **Subsistema de Logística de Transportes** (Mermaid)
5. **Subsistema de Operações Desportivas** (Mermaid)

---

## 1. DIAGRAMA DE CASOS DE USO (PlantUML)
*Cobre todas as 18 interações atómicas do sistema e os 5 papéis de utilizador.*

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle
skinparam monochrome true
skinparam shadowing false

title Diagrama de Casos de Uso - S.C. "Os Beirões" (vFinal)

actor "Utilizador" as U
actor "Presidente" as P
actor "Treinador" as T
actor "Jogador" as J
actor "Proprietário" as Prop

' Hierarquia de Atores
P --|> U
T --|> U
J --|> U
Prop --|> U

rectangle "Sistema de Gestão 'O Caderno do Quim'" {
    
    package "Gestão de Utilizadores e Acessos" {
        usecase "UC01: Autenticar no Sistema" as UC01
        usecase "UC02: Registar Novo Jogador" as UC02
        usecase "UC03: Inativar Utilizador" as UC03
        usecase "UC04: Procurar Jogador" as UC04
        usecase "UC05: Consultar Contacto de Emergência" as UC05
        usecase "UC18: Editar Utilizador" as UC18
    }

    package "Planeamento e Comunicação" {
        usecase "UC06: Criar Evento" as UC06
        usecase "UC07: Editar Evento" as UC07
        usecase "UC08: Cancelar Evento" as UC08
        usecase "UC09: Publicar Comunicado" as UC09
    }

    package "Operações Desportivas" {
        usecase "UC10: Efetuar Convocatória" as UC10
        usecase "UC11: Responder a Convocatória" as UC11
        usecase "UC12: Registar Presenças em Treino" as UC12
        usecase "UC13: Registar Resultado do Jogo" as UC13
    }

    package "Logística de Transportes (Boleias)" {
        usecase "UC14: Disponibilizar Viatura para Boleia" as UC14
        usecase "UC15: Editar Lugares da Viatura" as UC15
        usecase "UC16: Reservar Lugar em Viatura" as UC16
        usecase "UC17: Cancelar Reserva de Boleia" as UC17
    }
}

' Associações do Utilizador Geral (Ações que todos fazem)
U --> UC01
U --> UC18

' Associações exclusivas do Presidente
P --> UC02
P --> UC03
P --> UC04
P --> UC05
P --> UC09

' Associações partilhadas (Presidente e Treinador)
P --> UC06
P --> UC07
P --> UC08

T --> UC06
T --> UC07
T --> UC08

' Associações exclusivas do Treinador
T --> UC04
T --> UC05
T --> UC10
T --> UC12
T --> UC13

' Associações do Jogador
J --> UC11
J --> UC16
J --> UC17

' Associações do Proprietário
Prop --> UC14
Prop --> UC15

@enduml