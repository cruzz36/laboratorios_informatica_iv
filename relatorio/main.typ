#import "cover.typ": cover
#import "template.typ": *

#show: project

#cover(title: "Sistema de Gestão do Clube Desportivo", authors: (
  (name: "Rui Miguel Geraldes Branco da Cruz", number: "a104355"), 
  (name: "Rafael Ferreira Rodrigues", number: "a96640"), 
  (name: "David Filipe Rocha Figueiredo", number: "a104360"),
  (name: "Hugo Ferreira Soares", number: "a107293")),
  "Fevereiro, 2026")

#set page(numbering: "i", number-align: center)
#counter(page).update(1)

#heading(numbering: none, outlined: false)[Resumo]
<\<O resumo tem como objectivo descrever de forma sucinta o trabalho realizado. Deverá conter uma pequena introdução, seguida por uma breve descrição do trabalho realizado e terminando com uma indicação sumária do seu estado final. Não deverá exceder as 400 palavras.>>   

\

*Área de Aplicação*: Desenho e arquitetura de Sistemas de Software de Gestão.
// <\<Identificação da Área de trabalho. Por exemplo: Desenho e arquitectura de Sistemas de Bases de Dados.>>

*Palavras-Chave*: Java, Gestão de bases de dados, Arquitetura de Software, Engenharia de Requisitos, Conceção de Sistemas de Software, Vue.


#show outline: it => {
    show heading: set text(size: 18pt)
    it
}

#{
  show outline.entry.where(level: 1): it => {
    v(5pt)
    strong(it)
  }

  outline(
    title: [Índice], 
    indent:auto , 
  )
}

#v(-0.4em)
#outline(
  title: none,
  target: figure.where(kind: "attachment"),
  indent: n => 1em,
)

#outline(
  title: [Lista de Figuras],
  target: figure.where(kind: image),
)

#outline(
  title: [Lista de Tabelas],
  target: figure.where(kind: table),
)

// Make the page counter reset to 1
#set page(numbering: "1", number-align: center)
#counter(page).update(1)

#include "chapters/chapter1_v3.typ"

#include "chapters/chapter2_v2.typ"

#include "chapters/chapter3.typ"

#include "chapters/chapter4.typ"

#include "chapters/conclusion.typ"

#heading(numbering: none)[Referências]
// <\<Apresentar a lista de referências bibliográficas referidas ao longo do relatório; recomenda-se a utilização do formato Harvard - http://libweb.anglia.ac.uk/referencing/harvard.htm>>
// Author surname, initial. (Year) Book title. Edition. City: Publisher.

// <\<O Typst tem suporte nativo a listagem de referências. 
// Veja mais sobre aqui: https://typst.app/docs/reference/meta/bibliography/.>>

#heading(numbering: none)[Lista de Siglas e Acrónimos]

/ BD: Base de Dados
/ DW: Data Warehouse
/ OLTP: On-Line Analyical Processing

#heading(numbering: none)[Anexos]
// <\<Os anexos deverão ser utilizados para a inclusão de informação adicional necessária para uma melhor compreensão do relatório o para complementar tópicos, secções ou assuntos abordados. Os anexos criados deverão ser numerados e possuir uma designação. Estes dados permitirão complementar o Índice geral do relatório relativamente à enumeração e apresentação dos diversos anexos.>>

#attachment(caption: "Logo da Universidade do Minho", image("images/uminho.png"))

#bibliography("references.bib",style: "ieee")