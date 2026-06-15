classDiagram
    class ISSOperacoes {
        <<interface>>
        +efetuarConvocatoria(String jogoId, List~Jogador~ atletas) void
        +responderConvocatoria(String jogoId, Jogador atleta, String status) void
        +getConvocatoriaAtiva(String jogoId) Convocatoria
        +registarResultado(String jogoId, int favor, int contra) void
    }

    class SSOperacoesFacade {
        -EventoDAO eventosDAO
        +efetuarConvocatoria(String jogoId, List~Jogador~ atletas) void
        +responderConvocatoria(String jogoId, Jogador atleta, String status) void
        +getConvocatoriaAtiva(String jogoId) Convocatoria
        +registarResultado(String jogoId, int favor, int contra) void
    }

    class Jogo {
        -String adversario
        -int golosFavor
        -int golosContra
        -Convocatoria convocatória
        +setResultado(int f, int c) void
        +getConvocatoria() Convocatoria
    }

    class Convocatoria {
        -DateTime dataPublicacao
        -List~Jogador~ convocados
        -Map~String, Resposta~ respostas
        +adicionarConvocado(Jogador j) void
        +registarResposta(Jogador j, String status) void
    }

    class Resposta {
        -String status
        -DateTime dataResposta
        -Jogador autor
    }

    class EventoDAO {
        -Map~String, Evento~ cacheEventos
        +get(String id) Evento
        +put(String id, Evento e) void
        +contains(String id) boolean
        +list() List~Evento~
    }

    class Evento {
        <<abstract>>
        -String id
        -DateTime dataHora
        -String local
    }

    %% Relacionamentos
    ISSOperacoes <|.. SSOperacoesFacade
    SSOperacoesFacade "1" --> "1" EventoDAO
    
    EventoDAO "1" --> "0..*" Evento : [id]
    Evento <|-- Jogo
    
    %% Agregação de Objetos
    Jogo "1" o-- "0..1" Convocatoria
    Convocatoria "1" o-- "0..*" Jogador : agregados
    Convocatoria "1" o-- "0..*" Resposta : [jogadorId]
    Resposta "1" o-- "1" Jogador