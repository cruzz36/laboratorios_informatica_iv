= Conclusões e Trabalho Futuro

O trabalho desenvolvido demonstrou que é possível aplicar um processo rigoroso de engenharia de software — suportado por ferramentas LLM - a um contexto real e com fortes restrições, como é o caso do Sport Clube "Os Beirões". 

Ao longo do projeto, percorreu-se todo o ciclo de vida do software, desde a elicitação de requisitos até à prototipagem da implementação.
A utilização de LLM como assistente revelou-se produtiva, mas exigiu sempre supervisão crítica da equipa: em vários momentos os outputs foram rejeitados ou refinados por introduzirem ambiguidades, violarem o método adotado, ou sacrificarem detalhe em prol de abrangência. Esta dialética entre geração automática e revisão humana é, em si, uma conclusão metodológica importante do projeto.

Do ponto de vista técnico, a arquitetura de três camadas com Facade, DAOs e Vue.js mostrou-se adequada às restrições de literacia digital, custo nulo e mobilidade. A escolha do Raspberry Pi como servidor, mitigada pela política de backup híbrido e pelo túnel Cloudflare, resolve de forma pragmática o problema de infraestrutura sem incorrer em custos recorrentes.

Os 16 requisitos funcionais e 5 não funcionais elicitados, os 18 casos de uso especificados e os 11 diagramas de sequência produzidos constituem uma base sólida para a fase de implementação completa do sistema.