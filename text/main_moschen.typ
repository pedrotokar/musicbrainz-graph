// Configurações do documento (baseado em modelomoschen.typ)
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

#set document(
  title: "Estudo e visualização das colaborações da indústria musical como rede",
  author: "Pedro Santos Tokar",
)
#set page(
  paper: "a4",
  margin: (top: 3cm, left: 3cm, right: 2cm, bottom: 2cm),
)
#set text(font: "Times New Roman", size: 12pt, lang: "pt", region: "br")
#set par(justify: true, first-line-indent: 1.3cm)
#set heading(numbering: "1.")

// Estilização dos blocos de código
#show raw.where(block: true): it => block(
  width: 100%,
  inset: 8pt,
  radius: 3pt,
  fill: luma(248),
  stroke: 0.4pt + luma(200),
  breakable: true,
)[
  #set par(first-line-indent: 0cm, leading: 0.55em, justify: false)
  #set text(size: 8.8pt)
  #it
]

// -------------------------------------------------------------------------
// Capa
// -------------------------------------------------------------------------
#align(center)[
  #text(14pt, weight: "bold")[FUNDAÇÃO GETULIO VARGAS \ ESCOLA DE MATEMÁTICA APLICADA]
  
  #v(1fr)
  #text(12pt, weight: "bold")[PEDRO SANTOS TOKAR]
  
  #v(1fr)
  #text(12pt, weight: "bold")[ESTUDO E VISUALIZAÇÃO DAS COLABORAÇÕES DA INDÚSTRIA MUSICAL COMO REDE]
  
  #v(1fr)
  Rio de Janeiro \
  2026
]
#pagebreak()

// -------------------------------------------------------------------------
// Folha de Rosto
// -------------------------------------------------------------------------
#counter(page).update(1)
#align(center)[
  #text(12pt, weight: "bold")[PEDRO SANTOS TOKAR]
  
  #v(1fr)
  #text(12pt, weight: "bold")[ESTUDO E VISUALIZAÇÃO DAS COLABORAÇÕES DA INDÚSTRIA MUSICAL COMO REDE]
  
  #v(1fr)
  #align(right)[
    #box(width: 50%)[
      #set text(size: 10pt)
      #set par(justify: true, first-line-indent: 0pt)
      Trabalho de conclusão de curso entregue para a Escola de Matemática Aplicada (FGV/EMAp) como requisito para o grau de bacharel em Ciência de Dados e Inteligência Artificial.
      
      Área de estudo: Ciência de Redes e Visualização de Dados.
      
      Orientador: Flávio Codeço Coelho
    ]
  ]
  
  #v(1fr)
  Rio de Janeiro \
  2026
]
#pagebreak()

// -------------------------------------------------------------------------
// Ficha Catalográfica (descomentar caso solicitado)
// -------------------------------------------------------------------------
// #align(bottom)[
//   #align(center)[
//     #rect(width: 13.5cm, height: 8cm)[
//       #set text(size: 10pt)
//       #set align(left)
//       #set par(justify: false, first-line-indent: 0pt)
//       Ficha catalográfica elaborada pela BMHS/FGV
//       
//       Tokar, Pedro Santos \
//       #h(0.5cm) Estudo e visualização das colaborações da indústria musical como rede / Pedro Santos Tokar. -- 2026.\
//       #h(0.5cm) XX f.
//       
//       #h(0.5cm) Trabalho de Conclusão de Curso -- Escola de Matemática Aplicada.
//       
//       #h(0.5cm) Advisor: Flávio Codeço Coelho.\
//       #h(0.5cm) Includes bibliography.
//       
//       #h(0.5cm) 1. Redes Complexas 2. Banco de Dados Orientado a Grafos 3. Visualização da Informação I. Coelho, Flávio Codeço II. Escola de Matemática Aplicada III. Estudo e visualização das colaborações da indústria musical como rede
//     ]
//   ]
// ]
// #pagebreak()

// -------------------------------------------------------------------------
// Errata (opcional)
// -------------------------------------------------------------------------
// #heading(numbering: none, outlined: false)[Errata]
// #pagebreak()

// -------------------------------------------------------------------------
// Folha de Aprovação
// -------------------------------------------------------------------------
#align(center)[
  #text(12pt, weight: "bold")[PEDRO SANTOS TOKAR]
  
  #v(1fr)
  #text(12pt, weight: "bold")[ESTUDO E VISUALIZAÇÃO DAS COLABORAÇÕES DA INDÚSTRIA MUSICAL COMO REDE]
  
  #v(1fr)
  #align(right)[
    #box(width: 50%)[
      #set text(size: 10pt)
      #set par(justify: true, first-line-indent: 0pt)
      Trabalho de conclusão de curso entregue para a Escola de Matemática Aplicada (FGV/EMAp) como requisito para o grau de bacharel em Ciência de Dados e Inteligência Artificial.
      
      E aprovado em \_\_\_\_/\_\_\_\_/2026 \
      Pela comissão organizadora
    ]
  ]
  
  #v(1fr)
  #line(length: 60%) \
  Flávio Codeço Coelho \
  Escola de Matemática Aplicada
  
  // #v(1fr)
  // #line(length: 60%) \
  // Convidado 1 \
  // Instituição 1
  
  // #v(1fr)
  // #line(length: 60%) \
  // Convidado 2 \
  // Instituição 2
]
#pagebreak()

// -------------------------------------------------------------------------
// Dedicatória (opcional)
// -------------------------------------------------------------------------
// #v(1fr)
// #align(right)[
//   #box(width: 60%)[
//     Dedico este trabalho a...
//   ]
// ]
// #pagebreak()

// -------------------------------------------------------------------------
// Agradecimentos (opcional)
// -------------------------------------------------------------------------
// #heading(numbering: none, outlined: false)[Agradecimentos]
// Agradecimentos...
// #pagebreak()

// -------------------------------------------------------------------------
// Epígrafe (opcional)
// -------------------------------------------------------------------------
// #v(1fr)
// #align(right)[
//   #box(width: 50%)[
//     _"Citação..."_ \
//     _Autor_
//   ]
// ]
// #pagebreak()

// -------------------------------------------------------------------------
// Resumo
// -------------------------------------------------------------------------
#heading(numbering: none, outlined: false)[Resumo]

A indústria musical envolve uma vasta rede de colaborações entre artistas, grupos, compositores e
produtores cujas relações estruturais dificilmente são apreendidas pela análise isolada de
entidades individuais. Este trabalho apresenta o desenvolvimento do _MusicBrainz Network Viewer_,
uma plataforma web interativa voltada à modelagem, consulta e visualização da indústria musical
como uma rede complexa a partir da réplica aberta de dados do MusicBrainz. Para estruturar e
viabilizar consultas sobre dezenas de milhões de registros, modelou-se um banco de dados orientado
a grafos no Neo4j, acompanhado de um _pipeline_ de leitura em _streaming_ e ingestão em lotes dos
dados originais. Sobre o grafo modelado, foram deduzidos relacionamentos diretos de interesse do
domínio entre artistas — incluindo conexões musicais e pessoais, colaborações, regravações,
produções e _samples_ — habilitando consultas ágeis de vizinhança e de caminhos mínimos. A partir
dessa base, desenvolveu-se uma API REST em FastAPI e uma interface interativa em Svelte 5 e D3.js
estruturada em uma arquitetura orientada a interações. Como resultado, a plataforma oferece busca
aproximada ranqueada por grau, expansão sob demanda, codificação visual por tipo e direção de
relacionamento, inspeção detalhada com _links_ para o MusicBrainz, filtros dinâmicos por aresta e
por recorte temporal e descoberta de caminhos mínimos entre artistas distantes.

*Palavras-chave:* redes complexas. banco de dados orientado a grafos. visualização da informação. indústria musical. MusicBrainz.
#pagebreak()

// -------------------------------------------------------------------------
// Abstract
// -------------------------------------------------------------------------
#heading(numbering: none, outlined: false)[Abstract]

The music industry forms a vast collaboration network of artists, bands, songwriters, and
producers whose structural patterns are difficult to grasp through the isolated analysis of
individual entities. This work presents the development of _MusicBrainz Network Viewer_, an
interactive web platform designed to model, query, and visualize the music industry as a complex
network built from the open MusicBrainz database dumps. To structure and query tens of millions of
records, a graph database model was designed and populated in Neo4j through a streaming ingestion
and batch-loading pipeline. On top of the modeled graph, direct domain relationships between
artists were deduced — including musical and personal connections, collaborations, covers,
productions, and samples — enabling fast neighborhood traversals and shortest-path queries. Using
this database, a FastAPI REST service and an interactive Svelte 5 and D3.js frontend were built
around an interaction-oriented architecture. The resulting platform supports degree-ranked fuzzy
artist search, on-demand expansion, color encoding by relationship type and direction, detailed
tooltips linked to MusicBrainz, dynamic relationship and temporal filtering, and shortest-path
discovery between distant artists.

*Keywords:* complex networks. graph databases. information visualization. music industry. MusicBrainz.
#pagebreak()

// -------------------------------------------------------------------------
// Listas
// -------------------------------------------------------------------------
#outline(title: "Lista de ilustrações", target: figure.where(kind: image))
#pagebreak()

#outline(title: "Lista de tabelas", target: figure.where(kind: table))
#pagebreak()

#heading(numbering: none, outlined: false)[Lista de abreviaturas e siglas]
/ ACID: Atomicity, Consistency, Isolation, Durability
/ API: Application Programming Interface
/ APOC: Awesome Procedures on Cypher
/ ASCII: American Standard Code for Information Interchange
/ DOM: Document Object Model
/ HTTP: Hypertext Transfer Protocol
/ ISO: International Organization for Standardization
/ JSON: JavaScript Object Notation
/ LZMA2: Lempel-Ziv-Markov Chain Algorithm 2
/ REST: Representational State Transfer
/ SQL: Structured Query Language
/ SVG: Scalable Vector Graphics
/ UUID: Universally Unique Identifier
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

= Introdução

O termo "Indústria Musical" é usado para descrever e agrupar os vários
indivíduos e entidades (incluindo artistas, produtores musicais, cantores e
engenheiros de áudio) que trabalham na criação, produção, distribuição,
desenvolvimento e divulgação da música. Esses indivíduos e organizações precisam
se relacionar e colaborar uns com os outros para que o “produto final” da música seja
efetivamente produzido e possa chegar ao consumidor final.

As relações entre essas diversas entidades constituem uma estrutura de rede complexa, 
cujo estudo se faz essencial para a compreensão sistêmica da área: o entendimento 
de redes complexas não é alcançável simplesmente pelo estudo dos componentes isolados 
e exige o mapeamento das relações e estudo de suas propriedades @barabasi2016network. Portanto, o 
estudo da indústria musical como uma rede nos permite obter um entendimento melhor 
de seu funcionamento e evolução. 

//POSSÍVEL PONTO DE EXPANSÃO: puxar exemplos de áreas de estudo (inclusive de
// estudo humano) que tiveram avanços devido a trabalhos que faziam o
// tratamento adequado de redes

A compreensão de como produtores e corporações se posicionam e aproveitam
de colaborações entre artistas estratégicos para alavancar as vendas e crescimento 
do setor é um exemplo de investigação que se beneficia do entendimento e exploração 
da indústria como uma rede. A análise de surgimento e crescimento de novos artistas
ganha uma nova dimensão quando não apenas seus lançamentos, mas também suas 
colaborações com os outros envolvidos da rede, são estudados. 

//POSSÍVEL PONTO DE EXPANSÃO: puxar mais usos para um tratamento de rede, como
//ML de grafos, análise de gêneros, etc ancas para maximizar o alcance e o
//crescimento comercial. Mais do que negócios, a topologia dessa rede atua como
//um registro histórico vivo da evolução cultural: a formação de clusters
//(comunidades) e o fluxo de arestas entre eles evidenciam como gêneros
//musicais nascem, se fundem e como o intercâmbio contínuo de ideias entre
//profissionais culmina na inovação e na criação de novas obras. Por fim, o
//mapeamento e a modelagem formal dessas relações transcendem a análise
//descritiva do presente. Ao consolidar um grafo estruturado e bem fundamentado
//da indústria musical, este projeto atua como um habilitador técnico para
//futuras pesquisas. Ele prepara o terreno para aplicações avançadas de Machine
//Learning em Grafos (Graph ML), facilitando a criação de sistemas de
//recomendação sofisticados, a previsão de tendências ou a predição de futuras
//colaborações, consolidando o valor da análise de redes para a inteligência de
//dados na música.

Dada a relevância de se estudar a indústria não apenas pela ótica de participantes 
individuais, mas também pela ótica de suas relações, se faz necessária uma plataforma que
permita explorar seus dados com visualizações e ferramentas que evidenciem relações acima 
de atributos individuais. Uma plataforma com esse objetivo deve aplicar conceitos e técnicas 
advindos da área da visualização da informação, cujo propósito é utilizar representações 
visuais de dados abstratos para ampliar a cognição humana @mackinlay2011visualization.

//IDEIA ALTERNATIVA - CASO SEJA NECESSÁRIO DEIXAR MAIOR No entanto, a
// representação de redes complexas traz consigo o desafio de apresentar um
// grande volume de informações sem sobrecarregar o usuário ou criar
// emaranhados visuais ilegíveis. Para que essa plataforma seja verdadeiramente
// efetiva como uma ferramenta de exploração, seu desenvolvimento deve ser
// estritamente guiado por boas práticas e princípios de excelência gráfica.
// Segundo Edward Tufte, a excelência em representações gráficas consiste em
// comunicar ideias complexas com clareza, precisão e eficiência. A plataforma
// deve exibir os dados de forma a induzir o observador a focar na substância
// das informações — ou seja, nas interações e na dinâmica da indústria — em
// vez de se distrair com a metodologia ou com o próprio design da interface.

Ao transformar dados brutos e abstratos relativos à indústria em marcas gráficas que
aludam às suas conexões e propriedades estruturais de rede, uma ferramenta ideal transfere a 
carga de processamento da informação para a visão humana. Por meio da disposição dos dados 
de relações no espaço de uma forma eficiente, uma boa visualização reduz a necessidade de
buscas mentais exaustivas e permite que agrupamentos e padrões de colaboração sejam percebidos
facilmente pelo observador @mackinlay2011visualization. 

Esse tipo de funcionalidade facilita a exploração do tema para
pessoas interessadas em explorar melhor essa indústria, sejam elas:
- Pesquisadoras que queiram validar hipóteses e realizar estudos;
- Agentes que participam ativamente da indústria e desejam entender como se aproveitar de suas relações para se alavancar;
- Entusiastas do universo musical que buscam entender mais sobre os artistas e músicas que ouvem, identificando suas principais colaborações.

#pagebreak()

= Objetivo Final

O objetivo deste projeto é fornecer uma plataforma que permita realizar a visualização e
exploração de bases de dados relativas à indústria musical com um foco na estrutura de rede
dos dados. A plataforma é desenvolvida como uma aplicação web e sua principal funcionalidade
é fornecer uma visualização interativa da estrutura da rede, representando entidades como nós
de um grafo e suas relações como arestas. Devido à natureza complexa deste tipo de base de 
dados, a plataforma conta com ferramentas de interatividade que permitem filtrar entidades,
mover e manipular os elementos gráficos e evidenciar elementos específicos dentre os demais.

Todo o código-fonte desenvolvido neste trabalho, abrangendo os scripts de leitura e
pós-processamento do banco de dados, o serviço de _backend_ e a interface _frontend_, está
disponível publicamente no repositório do projeto em
#link("https://github.com/pedrotokar/musicbrainz-graph")[`https://github.com/pedrotokar/musicbrainz-graph`].

#pagebreak()

= Metodologia

== Dados Utilizados

A base de dados que representa a indústria musical utilizada para a realização do trabalho
é proveniente do projeto MusicBrainz @musicbrainz. O projeto consiste em uma enciclopédia online e de
código aberto de metadados musicais que visa ser a melhor fonte para dados desta natureza 
e oferecer uma linguagem universal para identificar músicas, habilitando a comunicação de
diferentes projetos relacionados ao tema.

Os dados do projeto, assim como a Wikipédia, são fornecidos por editores voluntários, que
contribuem para a base acrescentando novas entidades e editando as já existentes. Os dados
são licenciados, em sua maioria, na licença Creative Commons Zero 1.0 Universal, que permite
livre uso e distribuição deles sem nenhuma salvaguarda ou necessidade de autorização.

A organização da base de dados é feita por meio de diversas entidades, que representam
pessoas participantes da indústria (artistas, produtores musicais, liricistas, etc.) e 
produções musicais, tanto em nível abstrato (composições/músicas, álbuns) quanto em nível 
operacional (gravações, lançamentos de mídia, etc.). Além de atributos inerentes a cada 
entidade (artistas têm nomes, músicas têm duração, etc.), o projeto documenta diversas
formas de interação entre as entidades, característica essencial para a natureza da
análise de rede.

//Ideia para expandir: documentar aqui quais relações foram replicadas no banco
//de dados de grafo

O acesso aos dados do MusicBrainz pode ser realizado via requisição HTTP em uma API REST ou
via download de uma réplica completa do banco de dados do site. A escolha da opção se deu pela
natureza da ferramenta: para permitir que a rede seja visualizada e expandida de forma ágil e 
para a execução de algoritmos por cima dela, é necessário que os dados sejam acessados de forma
ágil. A API REST, apesar de ser gratuita e poder ser acessada sem nenhum tipo de autenticação, 
apresenta um limite aproximado de uma requisição por segundo. Este limite vai contra os requisitos
de acesso ágil às informações da rede, e por isso a opção escolhida foi o download da réplica 
do banco.

As entidades do MusicBrainz selecionadas e processadas para a construção da rede estão consolidadas na @tab:dados-musicbrainz, acompanhadas de uma breve descrição de seu significado no conjunto de
dados e na magnitude de seus registros.

#figure(
  caption: [Entidades do MusicBrainz utilizadas no projeto e magnitude de registros.],
  table(
    columns: (1.4fr, 3.6fr, 1.2fr),
    align: (left, left, right),
    [*Entidade*], [*Descrição*], [*Registros*],
    [Artist], [Músicos, grupos musicais e profissionais da indústria (como produtores, compositores e engenheiros de som).], [2,8 milhões],
    [Work], [Obras intelectuais e composições abstratas (canções, partituras ou letras), fundamentais para identificar autorias e versões regravadas (_covers_).], [2,7 milhões],
    [Release Group], [Agrupadores conceituais das diversas edições, tiragens e lançamentos de um mesmo produto musical (ex.: um mesmo álbum ou single lançado em diferentes mídias e países).], [4,4 milhões],
    [Release], [Produtos comerciais ou distribuições de mídia física ou digital contendo faixas musicais. Enquanto um Release Group representa um álbum, os releases são as diferentes edições/lançamentos em diferentes mercados desse álbum.], [5,5 milhões],
    [Recording], [Um áudio gravado de uma performance musical, que é posteriormente editado e inserido em uma faixa. Enquanto um Work é a criação artística musical, o Recording é sua performance.], [38,7 milhões],   
  )
) <tab:dados-musicbrainz> 

== Armazenamento e Banco de Dados orientado a Grafos

Definida a fonte de dados da indústria escolhida para alimentação da plataforma, se torna 
necessário definir a forma com que estes dados serão armazenados e servidos. 

A primeira opção
que pode ser considerada é usar um banco de dados relacional: os softwares de banco de dados
mais populares entre desenvolvedores são relacionais @dbengines2026 @stackoverflow2025, e
oferecem características atrativas como garantias fortes de integridade transacional 
(transações ACID: atômicas, consistentes, isoladas e duráveis), alta maturidade e suporte à
linguagem SQL. O próprio projeto MusicBrainz utiliza
um banco de dados PostgreSQL para armazenar seus dados.

Apesar de todas essas vantagens, os bancos de dados relacionais não são necessariamente eficientes
quando se trata de operações que exploram o relacionamento entre entidades. Embora a maioria dos
bancos relacionais suporte a modelagem de relacionamentos entre entidades e tenha ferramentas 
para fazer junções de tabelas (JOINs) baseadas nessas relações, essas operações podem executar 
múltiplas operações recursivas para consultas que exijam múltiplos níveis de conexão ou 
caminhos de tamanho variável. Nesses casos, as consultas exigem múltiplos cruzamentos de índices
que podem se tornar custosos ou inviáveis para execução em uma janela de tempo curta @robinson2015graph. 

//Se quiser expandir: escrever sobre o exemplo do join que tem no livro

Exemplos de perguntas relacionadas ao domínio da indústria da música que podem ser 
computacionalmente caras para serem respondidas usando um banco de dados relacional são aquelas
que exploram as relações de forma mais complexa, como "Qual o menor número de conexões (colaborações,
participações em grupos) que conecta Paul McCartney com Tim Maia?", "Artistas que lançam discos por produtoras iguais tendem a colaborar mais entre si?" e "Quais gêneros mais têm colaborações entre seus artistas, proporcionalmente?".

Os bancos de dados orientados a grafos (ou sistemas de gerenciamento de bancos de dados de grafos)
são sistemas de gerenciamento de bancos de dados que expõem um modelo de dados de grafo @robinson2015graph, com nós e arestas como principais elementos dos dados. Nesse tipo de banco, os
relacionamentos são prioritários e as linguagens de consulta são voltadas para a fácil manipulação
deles. Essa característica é desejável para o objetivo de analisar os dados da indústria como rede,
já que elimina a necessidade de desenho de um modelo relacional com tabelas de relacionamento muitos
para muitos entre os vários tipos de entidades presentes nos dados.

Esse tipo de banco também pode ser implementado com estruturas internas diferentes daquelas usadas
em bancos relacionais (apesar disso não ser necessariamente feito em todas as soluções). Um exemplo
é a estrutura de _adjacência livre de índices_ (do inglês, index-free adjacency): nos bancos que
a implementam, os nós armazenam ponteiros para outros nós, permitindo a exploração do grafo de forma
muito ágil e eliminando a necessidade de índices. Esse tipo de implementação permite que a estrutura
de relações seja muito melhor aproveitada em consultas e navegações complexas no grafo em comparação
com uma abordagem comum em um banco relacional @robinson2015graph.

Dadas as vantagens do uso de bancos de dados orientados a grafos para o desenvolvimento da plataforma,
a ferramenta escolhida foi o Neo4j @neo4j, um banco de dados de grafos nativo (ou seja, que
é implementado com a estrutura de _adjacência livre de índices_) e com nível de maturidade alto.

O Neo4j utiliza a linguagem de consulta Cypher para interação com os dados de grafos. Esta é uma
linguagem feita sob medida para o Neo4j, com uma sintaxe semelhante à da linguagem SQL e baseada
em padrões ASCII que replicam as conexões entre nós do grafo. Isso pode ser observado em consultas
simples, como em uma consulta para obter os artistas adjacentes a um artista de interesse:

```cypher
MATCH (artist:Artist {id: "eeb1195b-f213-4ce1-b28c-8565211f8e43"})
MATCH (artist)-[relationship]-(adjacentArtist:Artist)
RETURN artist, relationship, adjacentArtist;
```

Devido à natureza da implementação do banco, consultas como essas são altamente eficientes, já que
navegam e acessam apenas os nós necessários em cada expansão. O banco também permite encontrar
facilmente, via Cypher, o caminho mais curto entre dois nós. Por exemplo, após aplicados os
tratamentos ao grafo descritos nas seções posteriores, a consulta Cypher que responde à pergunta
proposta "Qual o menor número de conexões que conecta Paul McCartney com Tim Maia?" é:

```cypher
MATCH
  (a:Artist {id: "ba550d0e-adac-4864-b88b-407cab5e76af"}),
  (b:Artist {id: "446ac261-09ae-43f4-a7e1-2c753c0813ce"})
MATCH p = ANY SHORTEST (a) (
  ()-[:INF_HAS_MUSICAL_CONNECTION_TO
     |INF_HAS_PERSONAL_CONNECTION_TO
     |INF_COLLABORATED_WITH
     |INF_COVERED
     |INF_PRODUCED
     |INF_SAMPLED]-()
){1, 10} (b)
RETURN nodes(p) AS artists,
       relationships(p) AS relationships,
       length(p) AS distance;
```

Por fim, o Neo4j também possibilita integrar índices de busca textual diretamente às
consultas em Cypher, permitindo combinar a similaridade textual com informações topológicas do
próprio grafo, como o grau de conectividade dos nós, para ranquear e aprimorar a busca por nós
usando campos de texto.

== Modelagem e transformações aplicadas

=== Leitura e tratamento dos arquivos

Como introduzido anteriormente, o acesso à base de dados do MusicBrainz se deu pela
utilização de uma cópia completa do banco de dados. Essa cópia é disponibilizada regularmente
dividida em arquivos do tipo _tape archive_ (`tar`), um para cada entidade do banco de dados. 
Os arquivos são compactados utilizando o algoritmo de compressão _LZMA2_ e o programa `xz`, e 
dentro de cada contêiner `tar` há um único arquivo no formato JSON Lines (arquivo de texto 
com diversos documentos no formato `JSON` separados por delimitadores de linha), contendo 
os dados da respectiva entidade do banco.

Para a manipulação destes arquivos, foi desenvolvido um utilitário em Python responsável por
realizar a leitura dos dados, mapeá-los para o formato esperado pelo modelo definido para o
grafo e inseri-los no banco via transações Cypher.

O utilitário processa os arquivos com uma estratégia de leitura e descompactação em
_streaming_: em vez de descompactar os arquivos antes da leitura, o script utiliza o programa
`xz` para descomprimi-los à medida que são consumidos. Essa estratégia foi necessária devido ao
volume dos arquivos, que passam de 23,7 GiB compactados para 364,8 GiB descomprimidos.

O tratamento aplicado às entidades consistiu na seleção apenas dos campos relevantes e na
normalização dos campos de data para um formato padronizado (ISO 8601). Para viabilizar a
escrita de dezenas de milhões de nós e arestas, foram definidas restrições de unicidade sobre
os identificadores de cada entidade, evitando duplicidades e criando índices de busca rápida, e a
inserção foi realizada em lotes de 10.000 registros por transação, utilizando as
cláusulas `UNWIND` e `MERGE` do Cypher.

=== Modelagem do grafo e limpeza dos dados

Apesar do Neo4j ser um banco de dados de grafos sem esquema fixo, ou seja, não necessitar de
uma estrutura pré-definida e rígida de possíveis rótulos de nós, o script de processamento
segue uma modelagem bem definida, com rótulos de nó determinados de acordo com o tipo de
entidade do MusicBrainz e com relacionamentos fixos, descritos adiante.

A modelagem do grafo não replica todas as tabelas e entidades do esquema relacional original, 
priorizando uma estrutura mais enxuta e voltada à navegação entre artistas e obras. Apenas as
entidades `Artist`, `Work`, `Release Group`, `Release` e `Recording` são escritas no
banco de grafos. Para isso, foi necessária a remoção das entidades intermediárias `Track` 
e `Medium`: no modelo original, uma gravação (`Recording`) associa-se a uma faixa (`Track`), que
compõe uma mídia física ou digital (`Medium`), por sua vez pertencente a um lançamento (`Release`).

No grafo construído, essas duas camadas intermediárias foram omitidas como nós e incorporadas
como propriedades (`media_index`, `media_id`, `track_index` e `track_id`) em uma aresta direta 
entre entidades `Recording` e as `Release`s em que estão contidas
(`(Recording)-[:IS_CONTAINED_ON]->(Release)`). 
Essa escolha reduz drasticamente a quantidade de nós armazenados e elimina saltos 
intermediários sem perder a informação posicional das faixas.

Também adotou-se uma modelagem que priorizasse a simplicidade na definição dos tipos de
relacionamentos base entre as entidades. O MusicBrainz lista todos os tipos de relacionamentos
possíveis entre cada par de suas diferentes entidades, e os pares que contêm artistas são
aqueles com maior variedade de relacionamentos e vínculos possíveis (como _member of band_, 
_producer_, _composer_, _lyricist_ ou _married_). Por isso, os relacionamentos que envolvem
artistas foram simplificados para dois tipos genéricos: `IS_RELATED_TO` (entre pares de 
artistas) e `PARTICIPATED_IN` (entre artistas e gravações, lançamentos ou obras), 
armazenando os papéis específicos em uma lista na propriedade `subtypes` da aresta. O 
_trade-off_ dessa abordagem é evitar a explosão do número de tipos de arestas e a criação 
de múltiplas arestas paralelas durante a ingestão, ao custo de exigir filtragem sobre a 
propriedade `subtypes` nas etapas posteriores de processamento. 

Já relações mais simples e únicas entre determinados pares de entidades, como `SAMPLES` 
(única relação de interesse modelada entre gravações ou entre gravações e lançamentos) e 
`IS_PERFORMANCE_OF` (única relação entre gravações e obras) foram mantidas diretamente 
com seus tipos próprios. Os vínculos hierárquicos entre `Release` e `Release Group` e entre 
`Release` e `Recording` foram modelados como os tipos de relacionamento `IS_INSTANCE_OF` e 
`IS_CONTAINED_ON`. 

Por fim, os créditos artísticos foram modelados como um relacionamento explícito 
(`CREDITED_IN`), ligando artistas às gravações e lançamentos em que são creditados, 
por facilitar diretamente as etapas futuras de pós-processamento e a inferência 
das relações de interesse. O script Python extrai esses relacionamentos a partir da
hierarquia presente nos documentos JSON.

Concluída a carga base, aplica-se uma etapa de limpeza voltada à remoção de 
nós indesejados da rede. O MusicBrainz utiliza um conjunto de entidades especiais de 
catalogação (_Special Purpose Artists_), como `Various Artists`, `[unknown]`, 
`[traditional]` e `[anonymous]`, para atribuir créditos a coletâneas ou obras sem autoria 
identificada. 

Embora úteis para catalogação, esses nós atuam em uma rede complexa como _hubs_ artificiais: 
eles conectam artistas sem relação real entre si a uma distância de apenas dois saltos, 
distorcendo tanto a visualização da vizinhança quanto o cálculo de caminhos mínimos. 
Por esse motivo, 12 desses nós artificiais são removidos do banco antes da etapa 
de inferência de relacionamentos.

=== Dedução de relacionamentos 

Embora o grafo base já contenha os relacionamentos padrão entre artistas presentes no MusicBrainz, 
existem alguns relacionamentos de interesse para a exploração do conjunto de dados que não
são explícitos no grafo, isto é, não contêm uma aresta própria para si advinda dos relacionamentos
iniciais. Alguns exemplos incluem artistas que colaboraram entre si e artistas que regravaram 
músicas de outros artistas. 

Embora não estejam presentes de maneira explícita no MusicBrainz, esses relacionamentos são de
interesse para medir a influência de um músico ou banda e para encontrar ligações musicais entre 
dois artistas distantes. Eles podem ser deduzidos utilizando regras de travessia do grafo e
com o auxílio das entidades intermediárias (`Recording`, `Release` e `Work`). 

Para permitir que a aplicação utilize esses relacionamentos deduzidos do grafo, foi considerada
a opção de resolver os caminhos em tempo de consulta, isto é, sempre que uma consulta for realizada
no banco. Essa opção, porém, se mostra inviável por: (i) representar um custo maior em toda
consulta, além de repetir operações para consultas iguais e (ii) por não ser compatível com
expressões Cypher que executam algoritmos de busca no grafo, como busca por largura.

Para contornar esses problemas, implementou-se uma etapa de pós-processamento _offline_ que 
projeta e materializa arestas diretas entre nós `Artist`, identificadas pelo prefixo `INF_`.
Utilizando a própria linguagem Cypher, as arestas são deduzidas e escritas no banco na etapa
de pós-processamento. Nessa projeção, relacionamentos assimétricos preservam sua direção semântica 
(por exemplo, do produtor para o artista produzido), enquanto relacionamentos simétricos são 
armazenados uma única vez seguindo a convenção do nó de menor id ser a origem do relacionamento,
enquanto o artista de maior id é o alvo do relacionamento (`source.id < target.id`). 

Para viabilizar a execução sobre toda a base sem exceder a memória do banco, as consultas de 
pós-processamento operam em transações em lote (`IN TRANSACTIONS`). Além disso, metadados 
estruturados associados a cada aresta (como a lista de faixas de uma colaboração) são 
serializados em formato JSON devido à restrição do Neo4j quanto a listas aninhadas em 
propriedades, sempre acompanhados da menor data identificada (`start_date`) para habilitar 
filtros temporais na plataforma.

As subseções a seguir detalham as regras de travessia e a lógica adotada na dedução de cada tipo
de relacionamento materializado. As versões simplificadas das consultas Cypher executadas na etapa
de pós-processamento — omitindo cláusulas auxiliares de execução em lote e serialização de
propriedades — estão reunidas no @ap:cypher.

==== Relacionamento de regravações

O relacionamento `INF_COVERED` é uma aresta direcionada que conecta um artista que regravou uma
canção ao artista original da obra (`(coverArtist)-[:INF_COVERED]->(originalArtist)`). Embora o 
MusicBrainz associe diferentes gravações (`Recording`) a uma mesma composição abstrata (`Work`) 
por meio da aresta `IS_PERFORMANCE_OF`, a base não indica de forma explícita qual artista é o 
intérprete original de cada obra. Por essa razão, a dedução de regravações foi dividida em duas 
etapas sequenciais.

Na primeira etapa, identifica-se o artista original de cada obra por meio de uma heurística que
materializa a aresta auxiliar `INF_ORIGINAL_ARTIST` (@ap:original-artist). Para cada `Work`,
busca-se sua gravação mais antiga (nó com rótulo `Recording` que se relaciona com o `Work` via
uma aresta `IS_PERFORMANCE_OF`), ordenada pela menor data disponível entre a data da performance
e a data de lançamento das `Release`s associadas (que contêm o `Recording`, com o relacionamento
`IS_CONTAINED_ON`). Em seguida, reúnem-se como candidatos os compositores e letristas da obra
(nós com rótulo `Artist` que são origem de uma aresta `PARTICIPATED_IN` cujo alvo é o `Work`, com
subtipos `composer`, `writer` ou `lyricist`) e as bandas às quais pertencem (`IS_RELATED_TO` com
subtipos `member of band`, `founder` ou `subgroup`). Os candidatos creditados (`CREDITED_IN`)
nessa primeira gravação são marcados como artistas originais da obra.

A escolha de buscar por um nó `Artist` que represente um grupo contendo o compositor da obra
se deu para que o artista considerado autor original da música seja condizente com os créditos 
comumente atribuídos à música. Por exemplo, a música Hey Jude, apesar de ter atribuições de
escrita para Paul McCartney e John Lennon, é comumente creditada à banda The Beatles (da qual
os compositores participaram), e por isso é de maior interesse tomar a banda como artista original.

Com os artistas originais definidos, a segunda etapa cria a aresta `INF_COVERED` para todo artista
creditado em outra gravação da mesma obra (`rec.id <> o.recording_id`), desde que ele próprio não
seja um dos artistas originais daquela composição. A consulta (@ap:covered) agrega a lista de obras
regravadas (`covered_songs`) e a data mais antiga identificada (`start_date`).

Por se tratar de uma heurística sobre dados colaborativos, a abordagem possui limitações
conhecidas: ela pode não classificar corretamente o autor de obras clássicas ou tradicionais 
sem compositor gravado, nem de obras cujo compositor nunca as gravou (_shadow writers_) ou 
registros com datas ausentes que dificultam identificar a primeira gravação. De forma 
complementar, relações diretas `IS_RELATED_TO` com o subtipo `tribute` também originam arestas 
`INF_COVERED` (marcadas com `is_tribute_band`), desde que não exista uma aresta prévia derivada 
de obras, garantindo precedência à versão mais detalhada. Nesses casos, se entende que um artista
tributo, por definição, terá regravado músicas do artista original.

==== Relacionamento de colaborações

O relacionamento `INF_COLLABORATED_WITH` representa colaborações musicais diretas entre pares de
artistas. Por se tratar de uma relação simétrica, segue-se a convenção de armazenamento único
(`a.id < b.id`). A regra principal deduz colaborações a partir de gravações compartilhadas: dois
artistas distintos que aparecem creditados (`CREDITED_IN`) em uma mesma `Recording` são conectados
por essa aresta.

Durante a agregação (@ap:collaborated), a consulta reúne todas as gravações em comum entre o par
de artistas (`collaboration_recordings`) e obtém a data da primeira colaboração a partir da menor
data entre a performance da gravação e seus lançamentos associados.

Adicionalmente, relacionamentos explícitos `IS_RELATED_TO` do MusicBrainz com o subtipo
`collaboration` também são convertidos em arestas `INF_COLLABORATED_WITH` em uma etapa posterior.
Assim como no caso das regravações, a ordem de execução assegura que a versão deduzida a partir
de gravações, que é mais rica em metadados, já que encontra explicitamente a música com colaboração,
prevaleça quando o par de artistas já estiver conectado.

==== Conexões musicais e pessoais

Além das relações inferidas a partir de obras e gravações, os vínculos diretos entre artistas
armazenados nas arestas genéricas `IS_RELATED_TO` (ou seja, os que são registrados pelo próprio 
MusicBrainz) são reclassificados em duas categorias principais de relacionamento inferido, visando 
facilitar a filtragem e a leitura visual da rede:

- `INF_HAS_MUSICAL_CONNECTION_TO`: agrupa vínculos profissionais e artísticos diretos entre músicos
  ou bandas, abrangendo subtipos como `member of band`, `founder`, `subgroup`, `supporting musician`,
  `artistic director` e `teacher`;
- `INF_HAS_PERSONAL_CONNECTION_TO`: agrupa vínculos pessoais ou familiares documentados na base,
  incluindo os subtipos `parent`, `sibling`, `married`, `involved with` e `named after artist`.

Por representarem conexões simétricas, ambas seguem a convenção de orientação única
(`src.id < dst.id`), unificando em uma mesma aresta os subtipos acumulados entre o par de artistas
e preservando a menor data inicial registrada (`start_date`). A mesma etapa de classificação
(@ap:related) também gera as arestas complementares de `INF_COLLABORATED_WITH` (subtipo
`collaboration`) e `INF_COVERED` (subtipo `tribute`) mencionadas anteriormente, sem sobrescrever
aquelas já materializadas com metadados de gravações ou obras. Como o tipo da aresta resultante
varia dinamicamente conforme a classificação do bloco `CASE`, a criação do relacionamento utiliza
o procedimento `apoc.merge.relationship` (da biblioteca APOC do Neo4j) em substituição à cláusula
estática `MERGE`.

==== Relacionamento de produções

O relacionamento `INF_PRODUCED` é uma aresta direcionada que parte de um produtor musical em
direção a um artista por ele produzido (`(producer)-[:INF_PRODUCED]->(artist)`). Sua dedução
conecta um artista que participou com o papel de produtor (`PARTICIPATED_IN` contendo o subtipo
`producer`) em um lançamento (`Release`) ou gravação (`Recording`) a outro artista distinto
creditado (`CREDITED_IN`) nesse mesmo item.

Para a extração da data inicial de produção (`start_date`), a consulta (@ap:produced) distingue o
tipo da entidade intermediária: quando o crédito de produção ocorre diretamente em uma `Release`,
utiliza-se sua data de lançamento (`release_date`); quando ocorre em uma `Recording`, adota-se a
menor data disponível entre a data de performance e a data dos lançamentos que a contêm. Todos os
lançamentos e gravações produzidos para aquele artista são agregados na propriedade
`produced_recordings`. O armazenamento dos rótulos de nós `Release` e `Recording` produzidos é
importante para permitir que a ferramenta possa corretamente mostrar _links_ que permitam abrir
as obras no próprio site do MusicBrainz para exploração futura.

==== Relacionamento de sample

O relacionamento `INF_SAMPLED` é uma aresta direcionada que conecta um artista que utilizou um
trecho musical (_sample_) ao artista da obra original sampleada
(`(samplingArtist)-[:INF_SAMPLED]->(sampledArtist)`). Sua dedução percorre artistas creditados
(`CREDITED_IN`) em uma gravação (`Recording`) que possui uma aresta `SAMPLES` apontando para outra
gravação ou lançamento (`Recording|Release`) em que um artista distinto é creditado.

Na agregação (@ap:sampled), a propriedade `sampled_recordings` registra todos os pares de obras
envolvidos — armazenando, tanto para a gravação que faz o _sample_ quanto para o item sampleado,
seus identificadores, títulos e rótulos de nó (novamente permitindo a geração de _links_ diretos
para o MusicBrainz). A data inicial (`start_date`) corresponde à menor data disponível da gravação
que incorpora o _sample_, obtida entre sua data de performance e as datas dos lançamentos em que
está contida.

// TODO: avaliar incluir tabela/estatísticas do tamanho final do banco no Neo4j (nós, arestas
// base e quantidade de arestas materializadas por tipo de relacionamento INF_*).

== Arquitetura e implementação da plataforma

Com o grafo populado e as relações de interesse materializadas no Neo4j, a plataforma web foi
estruturada em dois módulos desacoplados: um serviço de _backend_, responsável por consultar o
banco de dados e expor uma API REST padronizada, e uma aplicação _frontend_, encarregada da
visualização interativa e do gerenciamento de estado e filtros no navegador.

=== Backend

O serviço de _backend_, assim como o utilitário de leitura dos arquivos do MusicBrainz, foi 
desenvolvido em Python, utilizando o _framework_ FastAPI em conjunto com o driver oficial 
assíncrono do Neo4j (`AsyncGraphDatabase`). 

A escolha do Python deve-se à agilidade de desenvolvimento e à coesão com o restante do 
_pipeline_ de ingestão e pós-processamento de dados. 
Já o _framework_ FastAPI destaca-se pelo suporte nativo à sintaxe de operações assíncronas
(`async`/`await`) do Python, permitindo aproveitar as conexões assíncronas que o Neo4j permite
manter com o banco e auxiliando no gerenciamento do ciclo de vida dessas conexões. O _framework_
também dá suporte à validação automática de entrada e saída dos _endpoints_ baseada em modelos
Pydantic. A definição explícita de contratos de resposta na API é especialmente vantajosa na 
integração com o _frontend_ desenvolvido em TypeScript, reduzindo inconsistências entre os dois 
lados da aplicação e ajudando a reforçar os contratos e interfaces entre _frontend_ e _backend_.

Os _endpoints_ da API REST se comportam de maneiras semelhantes: todos utilizam uma consulta já
definida no banco de dados, apenas alterando quais são os nós de interesse. Os objetos retornados
pelo driver do Neo4j após a execução da consulta passam por uma camada leve de normalização. Essa 
etapa abstrai detalhes internos de armazenamento do grafo: remove o prefixo `INF_` dos tipos de 
relacionamento, desserializa as propriedades estruturadas armazenadas como texto JSON (como 
listas de gravações ou músicas regravadas) e converte campos temporais nativos do banco para o 
formato ISO 8601.

Como a modelagem e a dedução dos relacionamentos ocorrem previamente em etapa _offline_, a camada
de consultas da API permanece bastante enxuta, concentrando-se em três _endpoints_ principais:

- `GET /artist/{artist_id}/adjacent`: retorna o artista solicitado e toda a sua vizinhança imediata
  conectada pelos seis tipos de relacionamentos materializados. Graças à etapa de pós-processamento,
  a consulta resume-se a uma travessia direta de um salto:

```cypher
MATCH (sourceArtist:Artist {id: $id})
MATCH (sourceArtist)-[relationship:INF_HAS_MUSICAL_CONNECTION_TO
                                  |INF_HAS_PERSONAL_CONNECTION_TO
                                  |INF_COLLABORATED_WITH
                                  |INF_COVERED
                                  |INF_PRODUCED
                                  |INF_SAMPLED]-(artist:Artist)
RETURN relationship, artist,
       startNode(relationship).id AS start_id,
       endNode(relationship).id AS end_id;
```

- `GET /artist/search`: realiza a busca de artistas por texto utilizando o índice _fulltext_
  (`artist_search`) do Neo4j com correspondência aproximada (sufixo `~`), tolerando pequenos erros
  de digitação. Para evitar que artistas homônimos pouco relevantes apareçam acima de artistas mais
  conhecidos, a consulta combina a pontuação de similaridade textual com um fator logarítmico do
  grau do nó no grafo base, retornando os dez primeiros resultados:

```cypher
CALL db.index.fulltext.queryNodes("artist_search", $query) YIELD node, score
MATCH (node)-[r:IS_RELATED_TO|CREDITED_IN|PARTICIPATED_IN]-()
WITH node, score, count(r) AS degree
RETURN node.id AS id,
       node.name AS name,
       node.disambiguation AS disambiguation,
       (score * (1 + log10(degree + 1))) AS finalScore
ORDER BY finalScore DESC
LIMIT 10;
```

O fator logarítmico é importante para evitar que a diferença de ordens de grandeza no grau dos nós
domine completamente a similaridade textual: por se tratar de uma rede complexa de cauda pesada, cuja distribuição de graus aproxima-se de uma lei de potência no regime livre de escala
($gamma approx 2,2$) @barabasi2016network, poucos artistas altamente conectados (_hubs_) possuem
milhares de arestas, enquanto a maioria possui apenas algumas conexões. Ao aplicar `log10(degree + 1)`,
a conectividade atua como um fator suave de desempate em favor de artistas mais relevantes, sem
sobrepor-se a correspondências textuais exatas.

// POSSÍVEL PONTO DE EXPANSÃO: adicionar uma subseção de caracterização da rede logo após as
// transformações (3.3), explorando a distribuição de graus em escala log-log (gamma ≈ 2,2),
// presença de hubs e comparação entre contagem de arestas (multigrafo) e vizinhos distintos.

- `GET /artist/{source_artist_id}/shortest/{target_artist_id}`: executa a consulta de caminho mínimo
  apresentada na seção anterior (`ANY SHORTEST`, limitada a até 10 saltos sobre os relacionamentos
  `INF_*`) e devolve os nós, as arestas e a sequência ordenada de identificadores do caminho
  encontrado.

=== Frontend

A interface web foi desenvolvida utilizando o _framework_ Svelte (versão 5) @svelte5docs, 
com a linguagem de programação _web_ TypeScript e a biblioteca D3.js @bostock2011d3 para a
simulação física e os cálculos geométricos do grafo. A escolha de desenvolver usando um
_framework_, em vez do uso direto de arquivos HTML e JavaScript, se deu pela facilidade de
desenvolvimento, já que os _frameworks_ modernos tornam mais simples adicionar reatividade e
reuso de componentes para a página. O uso da biblioteca D3 se deu pela sua alta gama de
recursos prontos voltados para visualização de dados, como gerenciadores de interações de
_zoom_ e, principalmente, o motor para cálculo das posições dos nós na tela.

Especificamente, o Svelte foi escolhido devido a seu modelo de reatividade, isto é, fazer
com que recursos que dependam de uma variável chamada de reativa sejam atualizados quando
seu valor é alterado. Em vez de, no navegador, reconstruir em memória uma árvore virtual da 
interface e compará-la com a versão anterior @harris2018vdom, o Svelte utiliza um sistema de
sinais. Durante a compilação e durante sua primeira execução, as dependências de uma variável
são mapeadas uma única vez, de forma que em atualizações futuras todos os recursos que precisam
de atualização já são conhecidos @svelte2023runes. Com isso, o navegador do usuário não precisa
resolver as dependências repetidas vezes dinamicamente, e portanto a execução da página é mais
rápida. Em um contexto de visualização de dados, em que diversas marcas gráficas são desenhadas
na tela para representar pontos de dados, essa característica é importante.

Uma decisão de design importante no desenvolvimento foi dividir os papéis entre D3.js e Svelte na
renderização da rede. Ao contrário do uso comum da biblioteca D3 como forma de manipular os
elementos na tela, ela foi usada exclusivamente para a camada matemática e física, por meio de
suas funções de cálculo da simulação baseada em forças (`d3-force`, combinando forças de enlace,
repulsão entre nós e centralização), além dos comportamentos de arrasto (`d3-drag`) e
_zoom_ (`d3-zoom`). As coordenadas calculadas pelo D3 são mantidas em estruturas reativas do Svelte
(`$state`), que é usado para o gerenciamento das marcações SVG. Essa separação simplificou o
controle de estilos dinâmicos, tornando mais natural a declaração das marcações e a implementação 
do destaque visual ao passar o cursor e da integração com elementos auxiliares da interface, como
os _tooltips_.

/*No nível de componentes, a aplicação separa a gestão de dados da camada visual por meio de dois
componentes principais: um gerenciador (`ArtistGraphManager`) e um visualizador (`Graph`). O
componente gerenciador concentra todo o estado canônico do grafo em memória, realiza a comunicação
com a API REST por meio de um módulo dedicado (`api-fetcher`), mantém a lista de interações ativas
e deriva os subconjuntos filtrados de nós e arestas (`filteredNodes` e `filteredEdges`). O
componente `Graph`, por sua vez, recebe apenas os dados já filtrados e mantém uma cópia interna
(`simulationNodes` e `simulationEdges`) destinada à simulação do D3. Esse isolamento impede que as
mutações de física (coordenadas e velocidades `x`, `y`, `vx` e `vy`) alterem o estado original do
componente pai. Sempre que o usuário clica em um nó para expandi-lo ou solicita a busca de um
caminho, o componente `Graph` apenas dispara funções de _callback_ fornecidas pelo pai, permanecendo
desacoplado da lógica de requisição e mutação de dados.*/

Para organizar de forma consistente a inclusão, remoção e filtragem de elementos no grafo, e
evitar o acoplamento entre operações de desenho do grafo, operações de filtragem nos dados
e gerenciamento dos comandos de interação utilizados pelo usuário, adotou-se uma arquitetura
orientada a interações baseada na classe abstrata `GraphInteraction` (em um padrão semelhante 
ao _Command_ @gamma1994design). Cada interação feita pelo usuário que faz novos nós serem 
exibidos no grafo é representada por uma instância de uma subclasse de `GraphInteraction`, 
armazenada em uma lista de interações ativas. Dessa forma, a inspeção de interações
realizadas e a adição e remoção delas podem ser feitas de uma única maneira, independentemente 
do tipo de interação.

O projeto implementa dois tipos de interação:

- `ExpandInteraction`: encapsula a expansão da vizinhança imediata de um artista a partir do
  _endpoint_ `/adjacent`;
- `PathInteraction`: encapsula a busca do menor caminho entre dois artistas a partir do _endpoint_
  `/shortest`.

Cada instância de interação guarda os nós e arestas retornados pela API, e eles são
associados àquela interação. São mantidos mapas de propriedade que registram, para 
cada nó e aresta em memória, o conjunto de interações ativas que os referenciam. Assim, 
desfazer uma interação consiste em remover seu identificador desses mapas, e um nó ou aresta 
só é descartado da memória quando nenhuma interação ativa o referencia mais. 

Cada interação também guarda e fornece o contexto visual de qualquer nó ou aresta sob sua 
perspectiva. Dessa forma, o papel de um nó na visualização passa a poder ser dependente
de uma interação, permitindo que a legenda de cores e o _tooltip_ de nós variem de
acordo com a interação selecionada pelo usuário. De maneira prática, esse sistema permite 
que apenas nós adjacentes a um artista tenham legenda de cores, por exemplo. A interação
também declara regras de permanência para os nós, tornando possível garantir, por exemplo, 
que o nó central de uma expansão e todos os nós e arestas de um caminho mínimo não sejam 
ocultados por filtros ativos.

Como refinamentos práticos, as interações implementam uma variação parametrizada do
padrão _Singleton_ @gamma1994design, utilizando referências fracas para evitar requisições
repetidas sem reter memória após a remoção; além disso, expansões executam de forma
concorrente sem bloquear a interface, registrando a intenção mais recente do usuário para impedir
que uma resposta atrasada desloque indevidamente o foco da câmera.

A filtragem de arestas e nós é feita de maneira _client-side_: o _backend_ envia todos os
relacionamentos inferidos do artista expandido, e a aplicação aplica reativamente 
os filtros por tipo e direção de relacionamento e o filtro temporal baseado na propriedade
`start_date` de cada aresta. O _trade-off_ dessa escolha é oferecer resposta instantânea 
ao alternar filtros ou ajustar o ano de corte sem disparar novas requisições HTTP, além de
simplificar o desenvolvimento, ao custo de trafegar um volume maior de dados na expansão 
inicial de artistas altamente conectados (_hubs_). Este é um ponto natural para otimização 
futura no servidor. 

#pagebreak()

= Resultados

O resultado final do projeto é o _MusicBrainz Network Viewer_, uma aplicação web interativa 
para exploração da rede de artistas e relacionamentos deduzidos a partir da base do 
MusicBrainz. A plataforma traduz a estrutura relacional armazenada no grafo em representações
visuais manipuláveis diretamente no navegador.

// TODO: avaliar incluir indicadores práticos de resultados (ex.: tempos de resposta das consultas,
// estatísticas consolidadas do banco/arestas materializadas ou outros indicadores quantitativos).

== Visualizações

A organização visual da aplicação prioriza a legibilidade da rede e o aproveitamento do espaço de
tela, alinhando-se ao propósito da visualização da informação de transferir parte da carga
cognitiva de análise para a percepção visual @mackinlay2011visualization. Para isso, a área de
renderização SVG do grafo ocupa toda a janela do navegador sobre um tema escuro de alto contraste,
enquanto os controles auxiliares (busca, filtros e lista de interações) são dispostos em painéis
flutuantes sobrepostos nas bordas, minimizando a obstrução da rede e maximizando a área
contínua dedicada à visualização.

A visualização principal utiliza marcas gráficas circulares para representar artistas (os nós
do grafo) e linhas conectando essas marcas para representar relacionamentos entre os artistas
(as arestas do grafo). Utilizando a simulação de forças do D3.js, são aplicadas forças de
enlace para artistas conectados e forças de repulsão para todos os pares de nós. O resultado
desta combinação é dependente da quantidade de conexões de um nó: nós que são conectados a
apenas um outro nó orbitam ao seu redor, enquanto nós ligados a mais de um artista tendem a
se posicionar em regiões intermediárias entre eles.

Dessa forma, artistas que compartilham múltiplas conexões tendem a formar agrupamentos
visuais naturais, evidenciando cenas musicais ou parcerias recorrentes. Sobre cada nó, o
nome do artista é exibido com contorno contrastante, preservando a leitura independentemente
da cor de preenchimento do círculo. A @fig:visao-geral ilustra a visualização principal da
aplicação após a expansão de artistas na rede.

#figure(
  kind: image,
  align(center + horizon)[
    #image("main_graph_viz.png", width: 90%)
  ],
  caption: [Visão geral da interface da ferramenta de visualização, destacando a organização espacial gerada pela simulação de forças e os painéis flutuantes de busca, legenda e filtros.]
) <fig:visao-geral>

Para codificar visualmente a natureza dos vínculos sem sobrecarregar o grafo com rótulos de texto
nas arestas, foi utilizada uma codificação por cor nos nós baseada em uma paleta qualitativa de 12
cores. Essa paleta distingue não apenas os seis tipos de relacionamentos materializados, mas
também a direção semântica nos relacionamentos assimétricos (`COVERED`, `PRODUCED` e `SAMPLED`):
por exemplo, um artista que regravou uma obra do artista de referência recebe uma tonalidade
diferente daquele que teve uma obra regravada por ele. O mesmo princípio aplica-se às relações de
produção e _sampling_.

Como a codificação de cor foi feita no nó e não em sua aresta, a legenda de cor é dependente
de um nó referencial. A determinação de qual é este nó referencial é feita de acordo com
a interação selecionada pelo usuário:

- Para a expansão de artistas, o artista expandido dessa interação recebe destaque próprio, 
  e os artistas diretamente relacionados a ele assumem a cor correspondente ao vínculo.

- Para a expansão de caminhos entre artistas, o artista origem recebe destaque próprio,
  e os demais artistas recebem a sua coloração baseada no artista do passo anterior. 

Nas duas interações, os nós presentes no grafo que não são relacionados à interação 
permanecem em tonalidade neutra, reduzindo o ruído visual durante a inspeção de redes 
maiores. Quando dois artistas compartilham mais de um tipo de relacionamento simultaneamente, 
uma ordem fixa de prioridade determina a cor exibida no nó (priorizando conexões musicais 
diretas e colaborações sobre vínculos secundários), enquanto o detalhamento completo de 
todas as relações permanece acessível sob demanda no _tooltip_.

Por fim, para facilitar a leitura em regiões densas do grafo, implementou-se um mecanismo de
destaque dinâmico ao passar o cursor sobre qualquer nó. Essa ação amplia discretamente o
nó focado, evidencia em alto contraste todas as arestas incidentes a ele e aplica uma borda
tracejada aos seus vizinhos imediatos, permitindo identificar rapidamente a vizinhança local sem
perder o contexto global da rede (@fig:hover-destaque).

#figure(
  kind: image,
  align(center + horizon)[
    #image("main_graph_viz_highlight.png", width: 90%)
  ],
  caption: [Mecanismo de destaque visual ao posicionar o cursor sobre um artista, evidenciando suas conexões diretas e vizinhos imediatos no grafo.]
) <fig:hover-destaque>

== Ferramentas interativas

Por se tratar de uma rede com milhões de artistas, com alguns podendo ter até milhares de
conexões, carregar todo o grafo de uma única vez seria inviável tanto computacionalmente 
quanto cognitivamente para o usuário. Por isso, a exploração na ferramenta ocorre de maneira
progressiva e orientada às ações do usuário, combinando: busca textual, expansão sob demanda,
inspeção detalhada, filtros dinâmicos e cálculo de caminhos mínimos.

O ponto de entrada da plataforma é um modal inicial de busca, que o usuário deve utilizar
para selecionar o primeiro artista ou banda a ser expandido. Esta mesma barra de busca (que
consome o _endpoint_ `/artist/search` do _backend_) sempre fica acessível no topo da tela,
e permite que artistas não exibidos na tela sejam expandidos. Além do nome do artista, a
lista suspensa exibe o campo de desambiguação (_disambiguation_) do MusicBrainz, facilitando
a distinção entre artistas homônimos e evitando que um artista que não é de interesse seja
escolhido por engano (@fig:modal-busca).

#figure(
  kind: image,
  align(center + horizon)[
    #image("modal_search.png", width: 40%)
  ],
  caption: [Modal exibido ao abrir a ferramenta. A mesma barra sempre é acessível no topo da interface de usuário.]
) <fig:modal-busca>

A partir da tela principal, a exploração expande-se diretamente sobre o grafo. Clicar em 
qualquer nó dispara uma nova interação de expansão de forma assíncrona, com sinais visuais 
do carregamento: uma animação pulsante na borda do nó é exibida enquanto a API é consultada 
e, após o término da consulta, a câmera suavemente se desloca para focar no artista expandido. 
O usuário também pode manipular diretamente a disposição dos nós arrastando-os individualmente
(_drag_) e ajustando o nível de aproximação (_zoom_ e _pan_), tanto pelo _scroll_ do mouse 
quanto pelos botões de controle no canto inferior direito.

Todas as interações realizadas (sejam de expansão de artista ou de menor caminho) são 
registradas e exibidas no painel inferior da interface (Artistas expandidos). O painel destaca
a interação selecionada no momento (isto é, a que define a legenda de cores e o _tooltip_ do
grafo), e permite a seleção de novas interações, com deslocamento do foco da câmera para 
a nova interação selecionada. O botão de fechamento em cada item desfaz aquela interação
específica, removendo do grafo apenas os nós e arestas que não são mais referenciados por 
nenhuma outra interação ativa.

Para permitir a inspeção dos detalhes subjacentes às conexões sem poluir o grafo com 
excesso de texto, é possível posicionar o cursor sobre qualquer nó para exibir um 
_tooltip_ próximo ao elemento (como ilustrado na @fig:hover-destaque). O _tooltip_ apresenta 
um link direto para a página do artista no MusicBrainz, um botão de ação para traçar 
caminhos mínimos a partir daquele nó e o detalhamento completo das relações sob a 
interação selecionada: quais são os subtipos de vínculos musicais e pessoais, quais foram 
as gravações em colaboração, obras regravadas, produções e pares de _sample_. Cada um 
desses itens listados é exibido como um link clicável para o respectivo registro no 
MusicBrainz, facilitando o aprofundamento da pesquisa diretamente na base original.

Para controlar a densidade visual da rede e permitir a exploração apenas de relacionamentos
de interesse, a interface oferece dois mecanismos de filtragem que atuam em conjunto 
(@fig:filtros):

- *Filtro de arestas integrado à legenda*: localizado no canto superior esquerdo, permite 
  ativar ou desativar individualmente cada tipo de relacionamento, incluindo o controle
  individual de cada direção em relacionamentos assimétricos (`COVERED`, `PRODUCED` e 
  `SAMPLED`). Nós que deixam de possuir arestas visíveis são ocultados automaticamente, 
  respeitando as regras de permanência definidas pelas interações ativas (nós de caminhos
  e nós expandidos nunca são ocultados pelos filtros);
- *Filtro temporal*: posicionado logo abaixo da legenda, disponibiliza um controle deslizante de
  ano de corte e uma opção para ocultar arestas sem data registrada. Esse controle permite
  acompanhar a evolução histórica das conexões de um artista ao longo das décadas.

#figure(
  kind: image,
  align(center + horizon)[
    #image("aux_filters.png", width: 90%)
  ],
  caption: [Aplicação dos filtros de tipo de relacionamento e de ano de corte sobre a visualização, reduzindo a densidade da rede para destacar conexões de interesse.]
) <fig:filtros>

Por fim, a ferramenta permite investigar conexões indiretas entre artistas distantes por meio da
busca de caminho mais curto. A funcionalidade é acionada diretamente pelo botão _"Traçar caminho
mais curto"_ no _tooltip_ de qualquer nó, abrindo um modal para a seleção do artista de destino
(semelhante ao de busca de artistas para expansão). Uma vez obtido o resultado do _backend_, o
caminho é adicionado como uma nova interação, com seus nós e arestas protegidos contra ocultação 
por filtros. Sob a perspectiva dessa interação, o artista de origem recebe destaque próprio, cada 
nó subsequente é colorido conforme sua relação com o passo anterior e seu _tooltip_ indica a posição
na sequência (_"Passo X de Y"_), permitindo verificar de forma transparente como dois artistas
aparentemente distantes se conectam na indústria musical (@fig:menor-caminho).

#figure(
  kind: image,
  align(center + horizon)[
    #image("graph_bfs.png", width: 90%)
  ],
  caption: [Exemplo de busca de caminho mínimo entre Paul McCartney e Tim Maia no _MusicBrainz Network Viewer_, exibindo a cadeia de artistas e relacionamentos que os conectam.]
) <fig:menor-caminho>

#pagebreak()

= Conclusão

O estudo da indústria musical, quando realizado utilizando lentes do estudo de grafos e redes,
evidencia relações estruturais que dificilmente seriam percebidas em análises isoladas que
desconsideram as conexões entre os agentes desse domínio. Apesar de representar uma excelente
fonte de informações e dados desta indústria, a base do MusicBrainz, devido a seu volume elevado
e organização, não é simples de se armazenar, consultar e realizar análises que se aproveitem
da estrutura de relacionamentos implícita.

Diante dessas limitações, este trabalho estruturou um fluxo completo de ingestão, transformação
e armazenamento, baseado em uma modelagem de grafos, que permite processar os dados brutos
exportados do MusicBrainz e armazená-los no banco de dados Neo4j. Além de executar o _pipeline_
de transformação, o fluxo também infere e materializa no banco relacionamentos de interesse
do domínio, etapa fundamental para permitir que operações de busca de vizinhos sejam feitas 
de maneira rápida e que operações de busca de menor caminho sejam realizadas sobre esses
relacionamentos com custos controláveis.

A partir desta base pós-processada, desenvolveu-se uma plataforma acessível via navegador web
(com auxílio dos _frameworks_ FastAPI e Svelte 5 e da biblioteca D3.js) que fornece visualizações
e ferramentas interativas construídas sobre a ideia de exploração dinâmica do grafo processado.
As ferramentas de interação são especialmente importantes neste contexto de alta quantidade
de dados, já que elas permitem que o usuário foque sua análise em pontos de dados de
seu interesse e organize a disposição dos elementos na tela de forma a favorecer a
compreensão da estrutura dos dados.

Conclui-se que a combinação entre modelagem orientada a grafos com relações previamente
materializadas e visualização interativa sob demanda atende ao objetivo de tornar explorável
uma base musical massiva. Essa abordagem apresenta algumas limitações conhecidas, como as lacunas
de cobertura e datas na base colaborativa do MusicBrainz, as restrições da heurística de 
regravações e a baixa diversidade de filtros, que não permitem manter e realçar apenas nós de
interesse do usuário em um nível mais alto de controle. Apesar disso, tanto o grafo 
estruturado quanto a arquitetura da aplicação foram concebidos de forma modular, podendo
ser reutilizados e estendidos futuramente para adicionar novos tipos de interação e ferramentas
na página.

#pagebreak()
// -------------------------------------------------------------------------
// Referências
// -------------------------------------------------------------------------
= Referências
//#bibliography("biblio.bib")
#bibliography("biblio.bib", full: true, title: none)

#pagebreak()
// -------------------------------------------------------------------------
// Apêndices
// -------------------------------------------------------------------------
#counter(heading).update(0)
#set heading(numbering: "A.1.", supplement: [Apêndice])

= Consultas Cypher de pós-processamento <ap:cypher>

Este apêndice reúne as versões simplificadas das consultas Cypher executadas na etapa de
pós-processamento do grafo para dedução e materialização dos relacionamentos inferidos (`INF_*`).
Para maior clareza, foram omitidas cláusulas auxiliares de execução em transações em lote
(`IN TRANSACTIONS`) e de serialização de listas em formato JSON. As versões completas das
consultas estão disponíveis no repositório do projeto em
#link("https://github.com/pedrotokar/musicbrainz-graph")[`https://github.com/pedrotokar/musicbrainz-graph`].

== Identificação do artista original (`INF_ORIGINAL_ARTIST`) <ap:original-artist>

```cypher
MATCH (w:Work)<-[perf:IS_PERFORMANCE_OF]-(reco:Recording)
OPTIONAL MATCH (reco)-[:IS_CONTAINED_ON]->(rel:Release)
WITH w, reco, MIN(coalesce(perf.start_date, rel.release_date)) AS first_date
WHERE first_date IS NOT NULL
ORDER BY first_date ASC, reco.id ASC
// Para cada obra w, seleciona a gravação mais antiga e cruza com os escritores e suas bandas
MATCH (w)<-[p:PARTICIPATED_IN]-(writer:Artist)
WHERE any(s IN p.subtypes WHERE s IN ["composer", "writer", "lyricist"])
OPTIONAL MATCH (writer)-[m:IS_RELATED_TO]-(band:Artist)
WHERE any(s IN m.subtypes WHERE s IN ["member of band", "founder", "subgroup"])
WITH w, reco, first_date,
     COLLECT(DISTINCT writer) + COLLECT(DISTINCT band) AS candidates
UNWIND candidates AS c
WITH DISTINCT w, reco, first_date, c
WHERE (c)-[:CREDITED_IN]->(reco)
MERGE (w)-[o:INF_ORIGINAL_ARTIST]->(c)
SET o.recording_id = reco.id, o.start_date = first_date;
```

== Dedução de regravações (`INF_COVERED`) <ap:covered>

```cypher
MATCH (coverArtist:Artist)-[:CREDITED_IN]->(rec:Recording)
      -[perf:IS_PERFORMANCE_OF]->(w:Work)
      -[o:INF_ORIGINAL_ARTIST]->(originalArtist:Artist)
WHERE rec.id <> o.recording_id
  AND NOT (w)-[:INF_ORIGINAL_ARTIST]->(coverArtist)
OPTIONAL MATCH (rec)-[:IS_CONTAINED_ON]->(rel:Release)
WITH coverArtist, originalArtist,
     COLLECT(DISTINCT [w.id, w.title]) AS covered_songs,
     MIN(coalesce(perf.start_date, rel.release_date)) AS first_date
MERGE (coverArtist)-[r:INF_COVERED]->(originalArtist)
SET r.covered_songs = covered_songs,
    r.start_date = first_date;
```

== Dedução de colaborações (`INF_COLLABORATED_WITH`) <ap:collaborated>

```cypher
MATCH (a:Artist)-[:CREDITED_IN]->(rec:Recording)<-[:CREDITED_IN]-(b:Artist)
WHERE a.id < b.id
OPTIONAL MATCH (rec)-[:IS_CONTAINED_ON]->(rel:Release)
WITH a, b, rec,
     MIN(coalesce(rec.performance_date, rel.release_date)) AS rec_date
WITH a, b,
     COLLECT(DISTINCT [rec.id, rec.title]) AS collaboration_recordings,
     MIN(rec_date) AS first_collaboration_date
MERGE (a)-[r:INF_COLLABORATED_WITH]->(b)
SET r.collaboration_recordings = collaboration_recordings,
    r.start_date = first_collaboration_date;
```

== Classificação de conexões diretas (`IS_RELATED_TO`) <ap:related>

```cypher
MATCH (x:Artist)-[rel:IS_RELATED_TO]->(y:Artist)
WHERE x <> y
WITH x, y, rel,
     CASE
       WHEN any(s IN rel.subtypes WHERE s IN ["member of band", "founder", ...])
       THEN "INF_HAS_MUSICAL_CONNECTION_TO"
       WHEN any(s IN rel.subtypes WHERE s IN ["parent", "sibling", "married", ...])
       THEN "INF_HAS_PERSONAL_CONNECTION_TO"
     END AS relType
WHERE relType IS NOT NULL
WITH
  CASE WHEN x.id < y.id THEN x ELSE y END AS src,
  CASE WHEN x.id < y.id THEN y ELSE x END AS dst,
  relType, rel.subtypes AS subtypes, rel.start_date AS startDate
WITH src, dst, relType,
     apoc.coll.toSet(apoc.coll.flatten(COLLECT(subtypes))) AS allSubtypes,
     MIN(startDate) AS firstDate
CALL apoc.merge.relationship(
  src, relType, {}, {subtypes: allSubtypes, start_date: firstDate}, dst, {}
) YIELD rel
RETURN count(rel);
```

== Dedução de produções (`INF_PRODUCED`) <ap:produced>

```cypher
MATCH (producer:Artist)-[p:PARTICIPATED_IN]->(item:Release|Recording)
      <-[:CREDITED_IN]-(artist:Artist)
WHERE "producer" IN p.subtypes AND producer <> artist
OPTIONAL MATCH (item)-[:IS_CONTAINED_ON]->(rel:Release)
WITH producer, artist, item,
     CASE
       WHEN "Release" IN labels(item) THEN item.release_date
       ELSE coalesce(item.performance_date, rel.release_date)
     END AS prodDate
WITH producer, artist,
     COLLECT(DISTINCT [item.id, item.title, labels(item)]) AS produced_recordings,
     MIN(prodDate) AS first_production_date
MERGE (producer)-[r:INF_PRODUCED]->(artist)
SET r.produced_recordings = produced_recordings,
    r.start_date = first_production_date;
```

== Dedução de _samples_ (`INF_SAMPLED`) <ap:sampled>

```cypher
MATCH (samplingArtist:Artist)-[:CREDITED_IN]->(rec:Recording)
MATCH (rec)-[:SAMPLES]->(sampledItem:Recording|Release)
      <-[:CREDITED_IN]-(sampledArtist:Artist)
WHERE samplingArtist <> sampledArtist
OPTIONAL MATCH (rec)-[:IS_CONTAINED_ON]->(rel:Release)
WITH samplingArtist, sampledArtist,
     COLLECT(DISTINCT [
       [rec.id, rec.title, labels(rec)],
       [sampledItem.id, sampledItem.title, labels(sampledItem)]
     ]) AS sampled_recordings,
     MIN(coalesce(rec.performance_date, rel.release_date)) AS first_date
MERGE (samplingArtist)-[r:INF_SAMPLED]->(sampledArtist)
SET r.sampled_recordings = sampled_recordings,
    r.start_date = first_date;
```
