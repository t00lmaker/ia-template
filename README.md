# autovalor

Plataforma de avaliação de veículos baseada em dados de mercado.

---

## Estrutura do repositório

```
autovalor/
│
├── frontend/                          # Apps React + Vite + TypeScript + Tailwind
│   ├── admin/                         # Sistema interno — avaliações, gestão
│   ├── vitrine/                       # Showroom público — catálogo de veículos
│   └── site/                          # Landing page do produto
│
├── backend/
│   └── api/                           # API Go
│       ├── cmd/
│       │   ├── lambda/main.go         # Entrypoint Lambda (prod / LocalStack)
│       │   └── api/main.go            # Entrypoint HTTP server (docker local)
│       ├── internal/
│       │   ├── handler/               # Lógica compartilhada entre entrypoints
│       │   └── domain/                # Regras de negócio
│       ├── Dockerfile.local           # Build para docker local (cmd/api)
│       └── Makefile
│
├── infra/
│   └── terraform/
│       ├── main.tf                    # Recursos compartilhados (todos os envs)
│       ├── variables.tf               # Declaração de variáveis
│       ├── outputs.tf                 # Outputs
│       ├── providers.tf               # Provider AWS + backend S3 vazio
│       ├── modules/
│       │   └── lambda/                # Módulo: Lambda + API GW + IAM + CloudWatch
│       └── environments/
│           ├── dev/
│           │   ├── terraform.tfvars   # Valores dev
│           │   └── backend.hcl        # Config S3 backend dev
│           └── prod/
│               ├── terraform.tfvars   # Valores prod
│               └── backend.hcl        # Config S3 backend prod
│
├── local/                             # Ambiente de desenvolvimento local
│   ├── docker-compose.aws.yml         # LocalStack (Lambda, API GW, DynamoDB, Logs)
│   ├── docker-compose.stack.yml       # Stackport — UI de containers
│   ├── docker-compose.apps.yml        # Apps: frontends + API HTTP
│   ├── localstack/init/               # Scripts de inicialização do LocalStack
│   ├── .env.example                   # Variáveis de ambiente (copiar para .env)
│   └── Makefile
│
├── tests/
│   ├── integration/
│   │   ├── run.sh                     # Orquestra todas as suítes de integração
│   │   └── api/
│   │       └── run.sh                 # Testes de integração da API
│   ├── e2e/
│   │   └── run.sh                     # Testes end-to-end (a implementar)
│   └── Makefile
│
├── Makefile                           # Ponto central — ver seção abaixo
└── package.json                       # npm workspaces (frontend/*)
```

---

## Makefile — sintaxe

```
make <domínio>/<ação>          # age em todos os alvos do domínio
make <domínio>/<ação>/<alvo>   # age em um alvo específico
```

**Alvos são dinâmicos** — detectados pelos diretórios de cada domínio.
Adicionar uma pasta = novo alvo disponível, sem tocar no Makefile.

| Como adicionar | Resultado |
|---|---|
| `mkdir frontend/portal` | `make front/build/portal` disponível |
| `mkdir backend/worker` | `make back/build/worker` disponível |
| `mkdir infra/terraform/environments/staging` | `make infra/plan/staging` disponível |
| `touch local/docker-compose.cache.yml` | `make local/up/cache` disponível |
| `mkdir tests/integration/auth` + `run.sh` | `make test/integration/auth` disponível |

---

## Makefile — referência de comandos

### `front` — `frontend/<app>/`

```bash
make front/dev                  # dev server: todas as apps
make front/dev/admin            # dev server: admin (:5173)
make front/dev/vitrine          # dev server: vitrine (:5174)
make front/dev/site             # dev server: site (:5175)

make front/build                # build: todas as apps
make front/build/admin          # build: só admin

make front/test                 # testes: todas as apps
make front/test/admin

make front/lint                 # lint: todas as apps
make front/lint/vitrine

make front/format               # format: todas as apps
make front/install              # npm install (workspace raiz)
```

### `back` — `backend/<serviço>/`

```bash
make back/build                 # compila todos os serviços
make back/build/api             # compila API Go → dist/function.zip (Lambda)

make back/dev                   # HTTP server local: todos
make back/dev/api               # HTTP server local (cmd/api) em :8080

make back/test                  # testes: todos
make back/test/api

make back/tidy                  # go mod tidy
make back/tidy/api

make back/clean                 # remove dist/
make back/clean/api
```

### `infra` — `infra/terraform/environments/<env>/`

Os arquivos `.tf` são compartilhados. Cada env tem seu `terraform.tfvars` e `backend.hcl`.

```bash
make infra/init/dev             # terraform init com backend dev
make infra/init/prod

make infra/plan                 # plan: todos os envs
make infra/plan/dev             # plan só dev
make infra/plan/prod

make infra/apply/dev            # ⚠️ aplica infra dev
make infra/apply/prod           # ⚠️ aplica infra prod

make infra/destroy/dev          # ⚠️ destroi infra dev

make infra/validate/dev         # valida configuração
make infra/output/dev           # mostra outputs do estado

make infra/fmt                  # formata todos os .tf
```

### `local` — `local/docker-compose.<camada>.yml`

Três camadas independentes, combináveis:

| Camada | Arquivo | O que sobe | Porta |
|---|---|---|---|
| `aws` | `docker-compose.aws.yml` | LocalStack: Lambda + API GW + DynamoDB + Logs | 4566 |
| `stack` | `docker-compose.stack.yml` | Stackport: UI de containers | 9090 |
| `apps` | `docker-compose.apps.yml` | Frontends + API HTTP | 5173-5175, 8080 |

```bash
make local/up                   # sobe todas as camadas
make local/up/aws               # sobe só LocalStack
make local/up/stack             # sobe só Stackport
make local/up/apps              # sobe só apps

make local/down                 # para tudo
make local/down/aws             # para só LocalStack

make local/reset                # destroi volumes + recria tudo
make local/reset/aws

make local/logs                 # tail logs de tudo
make local/logs/api             # tail logs da api

make local/status               # status de todas as camadas
```

### `test` — `tests/<suite>/run.sh`

Convenção: cada diretório de teste tem um `run.sh` executável.

```bash
make test                       # roda todos os testes
make test/integration           # roda todas as suítes de integração
make test/integration/api       # roda testes de integração da API
make test/e2e                   # roda testes end-to-end
```

---

## Primeiros passos

```bash
# 1. Instalar dependências JS
npm install

# 2. Configurar variáveis de ambiente local
cp local/.env.example local/.env

# 3. Subir ambiente local completo
make local/up

# 4. Dev server individual (em outro terminal)
make front/dev/admin            # http://localhost:5173

# 5. Backend Go (requer Go 1.23+)
cd backend/api && go mod tidy
make back/dev/api               # http://localhost:8080

# 6. Rodar testes
make front/test
make back/test/api
make test/integration
```

---

## Stack

| Camada | Tecnologia |
|---|---|
| Frontend | React 19, Vite 8, TypeScript 6, Tailwind v4 |
| Backend | Go 1.23, dois entrypoints: Lambda (prod) + HTTP server (local) |
| API Gateway | AWS API Gateway HTTP API v2 |
| Emulação AWS local | LocalStack (Lambda, API GW, DynamoDB, Logs) |
| Gestão de containers | Stackport |
| Orquestração local | Docker Compose (por camada) |
| IaC | Terraform >= 1.9, `.tf` compartilhados + `tfvars` por ambiente |
| Testes JS | Vitest, Testing Library |
| Testes Go | `go test` |
| Testes integração | Shell scripts (`run.sh` por diretório) |
