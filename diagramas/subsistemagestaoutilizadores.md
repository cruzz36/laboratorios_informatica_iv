classDiagram
    class ISSGestao {
        <<interface>>
        +autenticar(String contacto, String password) boolean
        +editarUtilizador(String id, Map dados) void
        +registarJogador(Map dados) void
        +inativarJogador(String id) void
        +procurarJogador(String query) List~Jogador~
    }

    class SSGestaoFacade {
        -UtilizadorDAO utilizadores
        +autenticar(String contacto, String password) boolean
        +editarUtilizador(String id, Map dados) void
        +registarJogador(Map dados) void
        +inativarJogador(String id) void
        +procurarJogador(String query) List~Jogador~
    }

    class Utilizador {
        -String id
        -String nome
        -String contacto
        -String password
        -boolean ativo
        +validarPassword(String password) boolean
    }

    class Jogador {
        -Date dataNasc
        -String posicao
        -String nomeEmergencia
        -String contactoEmergencia
    }

    class Treinador {
        -String licenca
    }

    class Presidente {
        -int anosMandato
    }

    class UtilizadorDAO {
        +get(String id) Utilizador
        +put(String id, Utilizador u) void
        +remove(String id) Utilizador
        +contains(String id) boolean
        +list() List~Utilizador~
    }

    %% Relacionamentos
    ISSGestao <|.. SSGestaoFacade
    SSGestaoFacade "1" --> "1" UtilizadorDAO
    UtilizadorDAO "1" --> "0..*" Utilizador : [id]
    
    Utilizador <|-- Jogador
    Utilizador <|-- Treinador
    Utilizador <|-- Presidente