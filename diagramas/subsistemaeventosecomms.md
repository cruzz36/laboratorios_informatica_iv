classDiagram
    class ISSEventos {
        <<interface>>
        +criarEvento(Map dados) void
        +editarEvento(String id, Map dados) void
        +cancelarEvento(String id) void
        +registarPresenca(String treinoId, String jogadorId, boolean presente, String nota) void
        +registarResultado(String jogoId, int golosFavor, int golosContra) void
        +publicarComunicado(Map dados) void
        +getComunicadosRecentes() List~Comunicado~
    }

    class SSEventosFacade {
        -EventoDAO eventos
        -ComunicadosDAO comunicados
        +criarEvento(Map dados) void
        +editarEvento(String id, Map dados) void
        +cancelarEvento(String id) void
        +registarPresenca(String treinoId, String jogadorId, boolean presente, String nota) void
        +registarResultado(String jogoId, int golosFavor, int golosContra) void
        +publicarComunicado(Map dados) void
        +getComunicadosRecentes() List~Comunicado~
    }

    class Evento {
        <<abstract>>
        -String id
        -DateTime dataHora
        -String local
        -String estado
        +isCancelado() boolean
    }

    class Treino {
        -Map~String, Presenca~ presencas
        +addPresenca(String jogadorId, Presenca p) void
    }

    class Jogo {
        -String adversario
        -int golosFavor
        -int golosContra
        -Convocatoria convocatoria
        +setResultado(int favor, int contra) void
    }

    class Comunicado {
        -String id
        -String titulo
        -String autor
        -DateTime data
        -String corpo
    }

    class EventoDAO {
        -Map~String, Evento~ cacheEventos
        +get(String id) Evento
        +put(String id, Evento e) void
        +list() List~Evento~
    }

    class ComunicadosDAO {
        +get(String id) Comunicado
        +put(String id, Comunicado c) void
        +list() List~Comunicado~
        +remove(String id) void
    }

    class Presenca {
        -boolean presente
        -String nota
    }

    %% Relacionamentos e Multiplicidade
    ISSEventos <|.. SSEventosFacade
    SSEventosFacade "1" --> "1" EventoDAO
    SSEventosFacade "1" --> "1" ComunicadosDAO
    
    EventoDAO "1" --> "0..*" Evento : [id]
    ComunicadosDAO "1" --> "0..*" Comunicado : [id]
    
    Evento <|-- Treino
    Evento <|-- Jogo
    
    Treino "1" --> "0..*" Presenca : [jogadorId]
    Jogo "1" o-- "0..1" Convocatoria