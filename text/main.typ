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

#set document(title: "Estudo e visualização das colaborações da indústria músical como rede", author: "Pedro Santos Tokar")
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
  #text(size: 14pt, weight: "bold")[
    Fundação Getulio Vargas \
    Escola de Matemática Aplicada \
    Curso de Graduação em Matemática Aplicada 
  ]

  #v(6cm)

  #text(size: 16pt, weight: "bold")[
    Estudo e visualização das colaborações \
    da indústria musical como rede.
  ]

  #v(2cm)

  #text(size: 14pt)[
    por Pedro Santos Tokar 
  ]

  #v(1fr) // Empurra o texto abaixo para o fim da página

  #text(size: 12pt)[
    Rio de Janeiro - Brasil \
    2026 
  ]
]

#pagebreak()

// -------------------------------------------------------------------------
// Folha de rosto
// -------------------------------------------------------------------------
#align(center)[
  #text(size: 14pt, weight: "bold")[
    Fundação Getulio Vargas \ 
    Escola de Matemática Aplicada \ 
    Curso de Graduação em Matemática Aplicada 
  ]

  #v(3cm)

  #text(size: 16pt, weight: "bold")[
    Estudo e visualização das colaborações \
    da indústria musical como rede.
  ]
]

#v(3cm)

#pad(left: 4cm, right: 0cm)[
  #text(size: 12pt)[
    "Declaro ser o único autor do presente projeto de monografia que
    refere-se ao plano de trabalho a ser executado para continuidade
    da monografia e ressalto que não recorri a qualquer forma de
    colaboração ou auxílio de terceiros para realizá-lo a não ser nos
    casos e para os fins autorizados pelo professor orientador." 
  ]
]

#v(2cm)

#align(center)[
  #text(size: 14pt)[
    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_
    
    
    Pedro Santos Tokar
  ]

  #v(1fr)

  #text(size: 14pt)[

    Orientador: Flávio Codeço Coelho
  ]

  #v(1fr)
  
  #text(size: 12pt)[
    Rio de Janeiro - Brasil \ 
    2026 // 
  ]
]

#pagebreak()

// -------------------------------------------------------------------------
// Folha de aprovação
// -------------------------------------------------------------------------
#align(center)[
  #text(size: 14pt, weight: "bold")[
    Fundação Getulio Vargas \
    Escola de Matemática Aplicada \ 
    Curso de Graduação em Matemática Aplicada 
  ]

  #v(3cm)

  #text(size: 16pt, weight: "bold")[
    Estudo e visualização das colaborações \
    da indústria musical como rede.
  ]
]

#v(2cm)

#pad(left: 4cm, right: 0cm)[
  #text(size: 12pt)[
    "Projeto de Monografia apresentado à Escola de Matemática
    Aplicada como requisito parcial para continuidade ao trabalho de
    monografia." // 
  ]
]

#v(2cm)
#align(center)[
  #text(size: 12pt)[
    ☐ Aprovado em \_\_\_\_ de \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ de \_\_\_\_\_\_\_\_\_ // 
  
    #v(1cm)
  
    Grau atribuído ao Projeto de Monografia: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ // 
  
    #v(2cm)
  
    Professor Orientador: Flávio Codeço Coelho \ // 
    Escola de Matemática Aplicada \ // 
    Fundação Getúlio Vargas // 
  ]
]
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
#counter(page).update(3)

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
estudo da indústria músical como uma rede nos permite obter um entendimento melhor 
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
- Entusiatas do universo músical que buscam entender mais sobre os artistas e músicas que ouvem, identificando suas principais colaborações.

#pagebreak()

= Objetivo Final

O objetivo deste projeto é fornecer uma plataforma que permita realizar a visualização e
exploração de bases de dados relativas a indústria músical com um foco na estrutura de rede
dos dados. A plataforma é desenvolvida como uma aplicação web e sua principal funcionalidade
é fornecer uma visualização interativa da estrutura da rede, representando entidades como nós
de um grafo e suas relações como arestas. Devido à natureza complexa deste tipo de base de 
dados, a plataforma conta com ferramentas de interatividade que permitem filtrar entidades,
mover e manipular os elementos gráficos e evidênciar elementos específicos dentre os demais.

#pagebreak()

= Metodologia

== Dados Utilizados

A base de dados que representa a indústria músical utilizada para a realização do trabalho
é proveniente do projeto MusicBrainz @musicbrainz. O projeto consiste em uma enciclopédia online e de
código aberto de metadados musicais que visa ser a melhor fonte para dados desta natureza 
e oferecer uma linguagem universal para identificar músicas, habilitando a comunicação de
diferentes projetos relacionados ao tema.

Os dados do projeto, assim como a Wikipédia, são fornecidos por editores voluntários, que
contribuem para a base acrescentando novas entidades e editando as já existentes. Os dados
são licenciados, em sua maioria, na licença Creative Commons Zero 1.0 Universal, que permite
livre uso e distribuição deles sem nenhuma salvaguarda ou necessidade de autorização.

A organização da base de dados é feita por meio de diversas entidades, que representam
pessoas participantes da indústria (artistas, produtores músicais, liricistas, etc.) e 
produções músicais, tanto em nível abstrato (composições/músicas, álbuns) quanto em nível 
operacional (gravações, lançamentos de mídia, etc.). Além de atributos inerentes a cada 
entidade (artistas tem nomes, músicas tem duração, etc.), o projeto documenta diversas
formas de interação entre as entidades, característica essencial para a natureza da
análise de rede.

//Ideia para expandir: documentar aqui quais relações foram replicadas no banco
//de dados de grafo

O acesso aos dados do MusicBrainz pode ser realizado via requisição HTTP em uma API REST ou
via download de uma réplica completa do banco de dados do site. A escolha da opção se deu pela
natureza da ferramenta: para permitir que a rede seja visualizada e expandida de forma ágil e 
para a execução de algorítmos por cima dela, é necesśario que os dados sejam acessados de forma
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
    [Release Group], [Agrupadores conceituais das diversas edições, tiragens e lançamentos de um mesmo produto músical (ex.: um mesmo álbum ou single lançado em diferentes mídias e países).], [4,4 milhões],
    [Release], [Produtos comerciais ou distribuições de mídia física ou digital contendo faixas musicais. Enquanto um Release Group representa um álbum, os releases são as diferentes edições/lançamentos em diferentes mercados desse álbum.], [5,5 milhões],
    [Recording], [Um áudio gravado de uma performance músical, que é posteriormente editado e inserido em uma faixa. Enquanto um Work é a criação artística músical, o Recording é sua performance.], [38,7 milhões],   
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
participações em grupos) que conecta Paul McCartney com Tim Maia?", "Artistas que lançam discos por produtoras iguais tendem a colaborar mais entre si?" e "Quais gêneros mais tem colaborações entre seus artistas, proporcionalmente?".

Os bancos de dados orientados a grafos (ou sistemas de gerenciamento de bancos de dados de grafos)
são sistemas de gerenciamento de bancos de dados que expõem um modelo de dados de grafo @robinson2015graph, com nós e arestas como principais elementos dos dados. Nesse tipo de banco, os
relacionamentos são prioritários e as linguagens de consulta são voltadas para a fácil manipulação
deles. Essa caracteristica é desejável para o objetivo de analisar os dados da indústria como rede,
já que elimina a necessidade de desenho de um modelo relacional com tabelas de relacionamento muito
para muito entre os vários tipos de entidades presentes nos dados.

Esse tipo de banco também pode ser implementado com estruturas internas diferentes daquelas usadas
em bancos relacionais (apesar disso não ser necessáriamente feito em todas as soluções). Um exemplo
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

Embora o grafo base já contenha toda a informação necessária para relacionar artistas por meio
de entidades intermediárias (`Recording`, `Release` e `Work`), resolver esses caminhos em tempo
de consulta mostra-se custoso para uma interface interativa — especialmente em buscas de menor
caminho de profundidade variável, como a apresentada na seção anterior. Para contornar essa
limitação, implementou-se uma etapa de pós-processamento _offline_ que projeta e materializa
arestas diretas entre nós `Artist`, identificadas pelo prefixo `INF_`.

Nessa projeção, relacionamentos assimétricos preservam sua direção semântica (por exemplo, do
produtor para o artista produzido), enquanto relacionamentos simétricos são armazenados uma
única vez seguindo a convenção `a.id < b.id`. Para viabilizar a execução sobre toda a base sem
exceder a memória do banco, as consultas de pós-processamento operam em transações em lote
(`IN TRANSACTIONS`). Além disso, metadados estruturados associados a cada aresta (como a lista
de faixas de uma colaboração) são serializados em formato JSON devido à restrição do Neo4j
quanto a listas aninhadas em propriedades, sempre acompanhados da menor data identificada
(`start_date`) para habilitar filtros temporais na plataforma.

(Esses abaixo seriam parágrafos bem curtos descrevendo a operação e mostrando a query simplificada)

==== Relacionamento de regravações

==== Relacionamento de colaborações

==== Relacionamento de produções

==== Relacionamento de sample

== Bibliotecas e frameworks 
(não sei se seriam esses nomes, mas a sessão falaria sobre como foi construído o front e o back. O porque dos frameworks e tradeoffs deles, e na parte do front um pouco da modelagem geral de classes e componentes)

=== backend

=== frontend

= Resultados

== Visualizações

== Ferramentas interativas

= Conclusão

#pagebreak()
// -------------------------------------------------------------------------
// Referências
// -------------------------------------------------------------------------
= Referências
//#bibliography("biblio.bib")
#bibliography("biblio.bib", full: true, title: none)
