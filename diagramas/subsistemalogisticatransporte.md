classDiagram
    class ISSLogistica {
        <<interface>>
        +disponibilizarBoleia(Map dados) void
        +editarLugaresBoleia(String id, int novosLugares) void
        +reservarLugar(String boleiaId, String jogadorId) void
        +cancelarReserva(String boleiaId, String jogadorId) void
        +consultarBoleiasJogo(String jogoId) List~Boleia~
    }

    class SSLogisticaFacade {
        -LogisticaDAO logistica
        +disponibilizarBoleia(Map dados) void
        +editarLugaresBoleia(String id, int novosLugares) void
        +reservarLugar(String boleiaId, String jogadorId) void
        +cancelarReserva(String boleiaId, String jogadorId) void
        +consultarBoleiasJogo(String jogoId) List~Boleia~
    }

    class Viatura {
        -String id
        -String modelo
        -int lugaresTotais
        -String proprietarioId
        +getLugaresTotais() int
    }

    class Boleia {
        -String id
        -String jogoId
        -String viaturaId
        -int lugaresVagos
        -List~String~ passageirosIds
        +adicionarPassageiro(String jogadorId) void
        +removerPassageiro(String jogadorId) void
        +temVagas() boolean
    }

    class LogisticaDAO {
        +getViatura(String id) Viatura
        +getBoleia(String id) Boleia
        +putViatura(String id, Viatura v) void
        +putBoleia(String id, Boleia b) void
        +listBoleiasPorJogo(String jogoId) List~Boleia~
        +removeBoleia(String id) void
    }

    %% Relacionamentos
    ISSLogistica <|.. SSLogisticaFacade
    SSLogisticaFacade "1" --> "1" LogisticaDAO
    
    LogisticaDAO "1" --> "0..*" Viatura : [id]
    LogisticaDAO "1" --> "0..*" Boleia : [id]
    
    Boleia "1" --> "0..*" Viatura : [viaturaId]
    Boleia "1" --> "0..*" String : [passageiroId]