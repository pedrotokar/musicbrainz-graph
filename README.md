# MusicBrainz Network Viewer

Aplicação web interativa desenvolvida como Trabalho de Conclusão de Curso (FGV/EMAp) para modelar, consultar e visualizar as relações da indústria musical como uma rede complexa a partir dos dados abertos do [MusicBrainz](https://musicbrainz.org/). O projeto engloba um pipeline de ingestão e pós-processamento em banco orientado a grafos (Neo4j), uma API REST em FastAPI e uma interface interativa em Svelte 5 e D3.js com busca aproximada, expansão sob demanda, filtros por relacionamento e recorte temporal, além de busca de caminhos mínimos entre artistas.

📄 **[Acessar o documento do TCC (PDF)](./text/main.pdf)**

🌐 **[Acessar a demonstração online](https://mb-network.northcentralus.cloudapp.azure.com/)**

## Estrutura do repositório

- `neo4j-populate/` — scripts de leitura em *streaming* dos *dumps* do MusicBrainz (`mbdump_parser_to_neo4j.py`) e pós-processamento/materialização das relações inferidas (`graph_post_processing.py` e `postprocess/*.cypher`).
- `musicgraph-backend/` — API REST em Python/FastAPI conectada ao Neo4j.
- `musicgraph-frontend/` — interface web em Svelte 5, TypeScript e D3.js.
- `text/` — código-fonte em Typst e figuras do documento do TCC.
- `local_deploy.py` — script auxiliar para subir Neo4j, backend e frontend localmente de uma vez.

## Pré-requisitos

- **Docker** (para executar o Neo4j com o plugin APOC)
- **Python 3.12+** e **[uv](https://docs.astral.sh/uv/)**
- **Node.js** e **npm**
- **`xz` e `tar`** (apenas para a etapa inicial de população do banco a partir dos *dumps*)

## Como executar

### 1. Instalar dependências

```bash
# Backend
cd musicgraph-backend
uv sync

# Frontend
cd ../musicgraph-frontend
npm install
```

### 2. Popular o banco de dados *(necessário apenas na primeira vez)*

1. Baixe os [*dumps* JSON do MusicBrainz](https://metabrainz.org/datasets/postgres-dumps#musicbrainz-json) (`artist.tar.xz`, `work.tar.xz`, `release-group.tar.xz`, `release.tar.xz` e `recording.tar.xz`) e coloque-os em `neo4j-populate/dumps/`.
2. Suba o container do Neo4j a partir de `neo4j-populate/`:
   ```bash
   cd neo4j-populate
   docker run --publish=7474:7474 --publish=7687:7687 \
     --volume=./data:/data \
     --env=NEO4J_AUTH=none \
     --env=NEO4J_PLUGINS='["apoc"]' \
     neo4j
   ```
3. Execute a ingestão base e o pós-processamento (que limpa entidades especiais, materializa as relações inferidas e cria o índice *fulltext* `artist_search`):
   ```bash
   python3 mbdump_parser_to_neo4j.py
   python3 graph_post_processing.py
   ```

### 3. Iniciar a aplicação

Com o banco já populado em `neo4j-populate/data/`, basta rodar na raiz do repositório:

```bash
python3 local_deploy.py
```

O script sobe o Neo4j (`:7474` / `:7687`), a API FastAPI (`http://localhost:8000`) e o frontend (`http://localhost:5173`). Digite o nome de um componente (`neo4j`, `backend` ou `frontend`) no terminal para reiniciá-lo, ou `exit` para encerrar tudo.

Caso prefira subir os serviços manualmente em terminais separados:

```bash
# Backend (em musicgraph-backend/)
uv run fastapi dev

# Frontend (em musicgraph-frontend/)
npm run dev
```
