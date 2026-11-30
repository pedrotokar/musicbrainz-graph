// Configurações do documento
#let R = math.RR
#let x = math.bold("x")
#let Normal = math.op("Normal")
#let Beta = math.op("Beta")
#let Bernoulli = math.op("Bernoulli")
#let tril = math.op("tril")
#let ev = math.EE
#let var = math.op("Var")
#let cor = math.op("Cor")
#let cov = math.op("Cov")

#set document(title: "Esse é o título do meu TCC", author: "Este é meu nome")
#set page(
  paper: "a4",
  margin: (top: 3cm, left: 3cm, right: 2cm, bottom: 2cm),
)
#set text(font: "Times New Roman", size: 12pt, lang: "pt", region: "br")
#set par(justify: true, first-line-indent: 1.3cm)
#set heading(numbering: "1.")

// -------------------------------------------------------------------------
// Capa
// -------------------------------------------------------------------------
#align(center)[
  #text(14pt, weight: "bold")[FUNDAÇÃO GETULIO VARGAS \ ESCOLA DE MATEMÁTICA APLICADA]
  
  #v(1fr)
  #text(12pt, weight: "bold")[ESTE É MEU NOME]
  
  #v(1fr)
  #text(12pt, weight: "bold")[ESSE É O TÍTULO DO MEU TCC: ESTE É O SUBTÍTULO DO MEU TCC]
  
  #v(1fr)
  Rio de Janeiro \
  2026
]
#pagebreak()

// -------------------------------------------------------------------------
// Folha de Rosto
// -------------------------------------------------------------------------
#align(center)[
  #text(12pt, weight: "bold")[ESTE É MEU NOME]
  
  #v(1fr)
  #text(12pt, weight: "bold")[ESSE É O TÍTULO DO MEU TCC: ESTE É O SUBTÍTULO DO MEU TCC]
  
  #v(1fr)
  #align(right)[
    #box(width: 50%)[
      #set text(size: 10pt)
      #set par(justify: true, first-line-indent: 0pt)
      Trabalho de conclusão de curso apresentado para a Escola de Matemática Aplicada (FGV/EMAp) como requisito para o grau de bacharel em Matemática Aplicada.
      
      Área de estudo: area de estudo.
      
      Orientador: Orientador
    ]
  ]
  
  #v(1fr)
  Rio de Janeiro \
  2021
]
#pagebreak()

// -------------------------------------------------------------------------
// Ficha Catalográfica
// -------------------------------------------------------------------------
#align(bottom)[
  #align(center)[
    #rect(width: 13.5cm, height: 8cm)[
      #set text(size: 10pt)
      #set align(left)
      Ficha catalográfica elaborada pela BMHS/FGV
      
      Sobrenome, Nome \
      #h(0.5cm) Esse é o título do meu TCC: Este é o subtítulo do meu TCC / Este é meu nome. -- 2021.\
      #h(0.5cm) 18 f.
      
      #h(0.5cm) Trabalho de Conclusão de Curso -- Escola de Matemática Aplicada.
      
      #h(0.5cm) Advisor: Orientador.\
      #h(0.5cm) Includes bibliography.
      
      #h(0.5cm) 1. Matemática 2. Aplicada 2. na matemática I. Sobrenome professor, Nome professor II. Escola de Matemática Aplicada III. Esse é o título do meu TCC
    ]
  ]
]
#pagebreak()

// -------------------------------------------------------------------------
// Errata
// -------------------------------------------------------------------------
#heading(outlined: false)[Errata]

#align(center)[
  #table(
    columns: 4,
    align: center,
    [*Folha*], [*Linha*], [*Onde se lê*], [*Leia-se*],
    [17], [8], [Matemtica], [Matemática]
  )
]
#pagebreak()

// -------------------------------------------------------------------------
// Folha de Aprovação
// -------------------------------------------------------------------------
#align(center)[
  #text(12pt, weight: "bold")[ESTE É MEU NOME]
  
  #v(1fr)
  #text(12pt, weight: "bold")[ESSE É O TÍTULO DO MEU TCC: ESTE É O SUBTÍTULO DO MEU TCC]
  
  #v(1fr)
  #align(right)[
    #box(width: 50%)[
      #set text(size: 10pt)
      #set par(justify: true, first-line-indent: 0pt)
      Trabalho de conclusão de curso apresentado para a Escola de Matemática Aplicada (FGV/EMAp) como requisito para o grau de bacharel em Matemática Aplicada.
      
      E aprovado em 21/12/2021 \
      Pela comissão organizadora
    ]
  ]
  
  #v(1fr)
  #line(length: 60%) \
  Orientador \
  Escola de Matemática Aplicada
  
  #v(1fr)
  #line(length: 60%) \
  Convidado 1 \
  Instituição 1
  
  #v(1fr)
  #line(length: 60%) \
  Convidado 2 \
  Instituição 2
]
#pagebreak()

// -------------------------------------------------------------------------
// Dedicatória
// -------------------------------------------------------------------------
#v(1fr)
#align(right)[
  #box(width: 60%)[
    Dedico essa dissertação a todas que lutaram para que eu estivesse aqui.
  ]
]
#pagebreak()

// -------------------------------------------------------------------------
// Agradecimentos
// -------------------------------------------------------------------------
#heading(outlined: false)[Agradecimentos]
Lembre de agradecer a quem te apoiou, como, por exemplo, orientador, família, agência de fomento, professores conselheiros.
#pagebreak()

// -------------------------------------------------------------------------
// Epígrafe
// -------------------------------------------------------------------------
#v(1fr)
#align(right)[
  #box(width: 50%)[
    _"If your experiment needs a statistician, you need a better experiment."_ \
    _Ernest Rutherford_
  ]
]
#pagebreak()

// -------------------------------------------------------------------------
// Resumo
// -------------------------------------------------------------------------
#heading(outlined: false)[Resumo]
Segundo a ABNT o resumo deve ressaltar o objetivo, o método, os resultados e as conclusões do documento. A ordem e a extensão destes itens dependem do tipo de resumo (informativo ou indicativo) e do tratamento que cada item recebe no documento original. O resumo deve ser precedido da referência do documento, com exceção do resumo inserido no próprio documento. (...) As palavras-chave devem figurar logo abaixo do resumo, antecedidas da expressão Palavras-chave:, separadas entre si por ponto e finalizadas também por ponto. Deve ser redigido na terceira pessoa do singular e quanto a sua extensão, o resumo deve ter de 150 a 500 palavras.

*Palavras-chave:* latex. abntex. editoração de texto.
#pagebreak()

// -------------------------------------------------------------------------
// Abstract
// -------------------------------------------------------------------------
#heading(outlined: false)[Abstract]
É a tradução do resumo para o inglês (Abstract), com a finalidade de facilitar a divulgação do trabalho em nível internacional.

*Keywords:* latex. abntex. editoração de texto.
#pagebreak()

// -------------------------------------------------------------------------
// Listas
// -------------------------------------------------------------------------
#heading(outlined: false)[Lista de abreviaturas e siglas]
/ ABNT: Associação Brasileira de Normas Técnicas
/ abnTeX: ABsurdas Normas para TeX
#pagebreak()

#heading(outlined: false)[Lista de símbolos]
/ $Gamma$: Letra grega Gama
/ $Lambda$: Lambda
/ $zeta$: Letra grega minúscula zeta
/ $in$: Pertence
#pagebreak()

// -------------------------------------------------------------------------
// Sumário
// -------------------------------------------------------------------------
#outline(title: "Sumário", depth: 3)//, indent: true)
#pagebreak()

// -------------------------------------------------------------------------
// Elementos Textuais
// -------------------------------------------------------------------------
#set page(numbering: "1")
#counter(page).update(15)

= Introdução
Parte em que o autor fornece uma visão global da pesquisa realizada.

= Objetivo Final

= Metodologia Utilizada

== Dados Utilizados

== Software de Banco de Dados orientado a Grafos

== Bibliotecas e frameworks

= Resultados

= Conclusão
Parte final do trabalho, apresenta as conclusões correspondentes aos objetivos ou hipóteses.

#pagebreak()
// -------------------------------------------------------------------------
// Referências
// -------------------------------------------------------------------------
= Referências
#bibliography("biblio.bib")