# Deploy na Azure (Terraform + Docker Compose)

Infraestrutura completa para hospedar **front-end (Svelte estático) + back-end (FastAPI) + Neo4j** em uma única VM Linux na Azure (ideal para o crédito do **Azure for Students**), com HTTPS automático via Caddy usando o domínio gratuito `.cloudapp.azure.com` da própria Azure.

## Arquitetura na VM

- **Caddy** (portas `80` e `443`): serve o build estático do Svelte em `/` e faz proxy reverso de `/api/*` para `backend:8000`, emitindo e renovando o certificado Let's Encrypt automaticamente.
- **FastAPI (`backend`)**: rede interna do Docker apenas (sem porta exposta).
- **Neo4j (`neo4j`)**: rede interna do Docker apenas, em modo **somente leitura** (`read-only`).

---

## Pré-requisitos locais

- Conta **Azure for Students** ativa
- [Azure CLI (`az`)](https://learn.microsoft.com/pt-br/cli/azure/install-azure-cli)
- [Terraform](https://developer.hashicorp.com/terraform/install) (`>= 1.5`)
- Chave SSH RSA local (a Azure só aceita RSA: `ssh-keygen -t rsa -b 4096 -f ~/.ssh/id_rsa_azure`)

---

## Passo a passo

### 1. Autenticar na Azure

```bash
az login
```

### 2. Provisionar a VM com Terraform

```bash
cd deploy/terraform
cp terraform.tfvars.example terraform.tfvars
```

Edite `terraform.tfvars` e escolha um `dns_label` único na região (ex.: `musicbrainz-graph-pedro`). Depois execute:

```bash
terraform init
terraform apply
```

Ao final, o Terraform exibirá `fqdn`, `app_url` e `ssh_command`. Aguarde ~2 minutos após a criação para o `cloud-init` terminar de instalar o Docker (você pode acompanhar via SSH com `cloud-init status --wait`).

### 3. Enviar os dados do Neo4j para a VM

**Importante:** pare o Neo4j local antes de sincronizar os arquivos para não copiar o banco em estado inconsistente.

```bash
rsync -avz --progress neo4j-populate/data/ azureuser@<FQDN>:/opt/musicbrainz/neo4j-data/
```

*(Dica: o banco completo tem ~32 GB; o `rsync` retoma automaticamente se a conexão cair.)*

### 4. Subir a aplicação na VM

Conecte via SSH (`ssh azureuser@<FQDN>`) e execute:

```bash
cd /opt/musicbrainz
git clone https://github.com/pedrotokar/musicbrainz-graph.git app
cd app/deploy
cp .env.example .env
```

Edite o `.env` colocando o `DOMAIN` retornado pelo Terraform (saída `fqdn`), e suba os containers:

```bash
docker compose -f docker-compose.prod.yml up -d --build
```

Acompanhe o boot (o Neo4j pode levar ~30–60s na primeira subida; o backend espera o healthcheck automaticamente):

```bash
docker compose -f docker-compose.prod.yml logs -f
```

Quando o Caddy emitir o certificado TLS, o sistema estará no ar em `https://<FQDN>`.

---

## Comandos úteis

- **Atualizar código** (dentro da VM em `/opt/musicbrainz/app`):
  ```bash
  git pull
  cd deploy && docker compose -f docker-compose.prod.yml up -d --build
  ```
- **Desmontar toda a infraestrutura na Azure** (para parar de consumir crédito):
  ```bash
  cd deploy/terraform
  terraform destroy
  ```
