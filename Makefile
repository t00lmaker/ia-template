.DEFAULT_GOAL := help
MAKEFLAGS     += --no-print-directory

# ── Diretórios base ───────────────────────────────────────────────────────────
FRONTEND_DIR  := frontend
BACKEND_DIR   := backend
INFRA_ENV_DIR := infra/terraform/environments
INFRA_TF_DIR  := infra/terraform
TEST_DIR      := tests
LOCAL_DIR     := local

# ── Alvos dinâmicos (detectados pelos diretórios) ─────────────────────────────
# find -maxdepth 1 -type d garante apenas subdiretórios diretos
_subdirs      = $(shell find $1 -maxdepth 1 -mindepth 1 -type d -exec basename {} \; 2>/dev/null | sort)

FRONT_APPS    := $(call _subdirs,$(FRONTEND_DIR))
BACK_SERVICES := $(call _subdirs,$(BACKEND_DIR))
INFRA_ENVS    := $(call _subdirs,$(INFRA_ENV_DIR))
TEST_SUITES   := $(call _subdirs,$(TEST_DIR))
LOCAL_LAYERS  := $(patsubst docker-compose.%.yml,%,\
                   $(notdir $(wildcard $(LOCAL_DIR)/docker-compose.*.yml)))

# ═════════════════════════════════════════════════════════════════════════════
# FRONTEND — make front/<ação>[/<app>]
# Apps detectadas: $(FRONT_APPS)
# ═════════════════════════════════════════════════════════════════════════════

front/dev:
	@for app in $(FRONT_APPS); do $(MAKE) front/dev/$$app; done

front/dev/%:
	cd $(FRONTEND_DIR)/$* && npm run dev

front/build:
	@for app in $(FRONT_APPS); do $(MAKE) front/build/$$app; done

front/build/%:
	cd $(FRONTEND_DIR)/$* && npm run build

front/test:
	@for app in $(FRONT_APPS); do $(MAKE) front/test/$$app; done

front/test/%:
	cd $(FRONTEND_DIR)/$* && npm run test

front/lint:
	@for app in $(FRONT_APPS); do $(MAKE) front/lint/$$app; done

front/lint/%:
	cd $(FRONTEND_DIR)/$* && npm run lint

front/format:
	@for app in $(FRONT_APPS); do $(MAKE) front/format/$$app; done

front/format/%:
	cd $(FRONTEND_DIR)/$* && npm run format

front/install:
	@for app in $(FRONT_APPS); do cd $(FRONTEND_DIR)/$$app && npm install && cd -; done

# ═════════════════════════════════════════════════════════════════════════════
# BACKEND — make back/<ação>[/<serviço>]
# Serviços detectados: $(BACK_SERVICES)
# ═════════════════════════════════════════════════════════════════════════════

back/build:
	@for svc in $(BACK_SERVICES); do $(MAKE) back/build/$$svc; done

back/build/%:
	@mkdir -p $(BACKEND_DIR)/$*/dist
	cd $(BACKEND_DIR)/$* && GOOS=linux GOARCH=arm64 go build -tags lambda.norpc -o dist/bootstrap ./cmd/lambda
	cd $(BACKEND_DIR)/$* && zip -j dist/function.zip dist/bootstrap

back/dev:
	@for svc in $(BACK_SERVICES); do $(MAKE) back/dev/$$svc; done

back/dev/%:
	cd $(BACKEND_DIR)/$* && go run ./cmd/api

back/test:
	@for svc in $(BACK_SERVICES); do $(MAKE) back/test/$$svc; done

back/test/%:
	cd $(BACKEND_DIR)/$* && go test ./...

back/clean:
	@for svc in $(BACK_SERVICES); do $(MAKE) back/clean/$$svc; done

back/clean/%:
	rm -rf $(BACKEND_DIR)/$*/dist/

back/tidy:
	@for svc in $(BACK_SERVICES); do $(MAKE) back/tidy/$$svc; done

back/tidy/%:
	cd $(BACKEND_DIR)/$* && go mod tidy

# ═════════════════════════════════════════════════════════════════════════════
# INFRA — make infra/<ação>[/<env>]
# Envs detectados: $(INFRA_ENVS)
# .tf compartilhados em infra/terraform/
# tfvars + backend.hcl por env em infra/terraform/environments/<env>/
# ═════════════════════════════════════════════════════════════════════════════

infra/init:
	@for env in $(INFRA_ENVS); do $(MAKE) infra/init/$$env; done

infra/init/%:
	terraform -chdir=$(INFRA_TF_DIR) init \
		-backend-config=environments/$*/backend.hcl \
		-reconfigure

infra/plan:
	@for env in $(INFRA_ENVS); do $(MAKE) infra/plan/$$env; done

infra/plan/%:
	terraform -chdir=$(INFRA_TF_DIR) plan \
		-var-file=environments/$*/terraform.tfvars

infra/apply:
	@for env in $(INFRA_ENVS); do $(MAKE) infra/apply/$$env; done

infra/apply/%:
	terraform -chdir=$(INFRA_TF_DIR) apply \
		-var-file=environments/$*/terraform.tfvars

infra/destroy:
	@for env in $(INFRA_ENVS); do $(MAKE) infra/destroy/$$env; done

infra/destroy/%:
	terraform -chdir=$(INFRA_TF_DIR) destroy \
		-var-file=environments/$*/terraform.tfvars

infra/validate:
	@for env in $(INFRA_ENVS); do $(MAKE) infra/validate/$$env; done

infra/validate/%:
	terraform -chdir=$(INFRA_TF_DIR) validate

infra/output:
	@for env in $(INFRA_ENVS); do $(MAKE) infra/output/$$env; done

infra/output/%:
	terraform -chdir=$(INFRA_TF_DIR) output

infra/fmt:
	terraform fmt -recursive $(INFRA_TF_DIR)

# ═════════════════════════════════════════════════════════════════════════════
# LOCAL — make local/<ação>[/<camada>]
# Camadas detectadas pelos arquivos: local/docker-compose.<camada>.yml
# Camadas atuais: $(LOCAL_LAYERS)
# ═════════════════════════════════════════════════════════════════════════════

local/up:
	@for layer in $(LOCAL_LAYERS); do $(MAKE) local/up/$$layer; done

local/up/%:
	docker compose -f $(LOCAL_DIR)/docker-compose.$*.yml up -d

local/down:
	@for layer in $(LOCAL_LAYERS); do $(MAKE) local/down/$$layer; done

local/down/%:
	docker compose -f $(LOCAL_DIR)/docker-compose.$*.yml down

local/reset:
	@for layer in $(LOCAL_LAYERS); do $(MAKE) local/reset/$$layer; done

local/reset/%:
	docker compose -f $(LOCAL_DIR)/docker-compose.$*.yml down -v
	docker compose -f $(LOCAL_DIR)/docker-compose.$*.yml up -d

local/logs:
	@for layer in $(LOCAL_LAYERS); do $(MAKE) local/logs/$$layer; done

local/logs/%:
	docker compose -f $(LOCAL_DIR)/docker-compose.$*.yml logs -f

local/status:
	@for layer in $(LOCAL_LAYERS); do \
		echo "=== $$layer ==="; \
		docker compose -f $(LOCAL_DIR)/docker-compose.$$layer.yml ps; \
	done

# ═════════════════════════════════════════════════════════════════════════════
# TEST — make test[/<suite>[/<subdir>]]
# Suítes detectadas: $(TEST_SUITES)
# Convenção: cada diretório de teste tem um run.sh executável
# ═════════════════════════════════════════════════════════════════════════════

test:
	@for suite in $(TEST_SUITES); do $(MAKE) test/$$suite; done

test/%:
	@bash $(TEST_DIR)/$*/run.sh

# ═════════════════════════════════════════════════════════════════════════════
# HELP
# ═════════════════════════════════════════════════════════════════════════════

help:
	@echo ""
	@echo "  autovalor — make <domínio>/<ação>[/<alvo>]"
	@echo ""
	@echo "  Sem alvo → age em todos. Com alvo → age no específico."
	@echo ""
	@printf "  \033[1m%-10s  %-12s  %-32s  %s\033[0m\n" "Domínio" "Ações" "Alvo (opcional)" "Detectados"
	@printf "  %-10s  %-12s  %-32s  %s\n" "--------" "------" "---------------" "----------"
	@printf "  \033[36m%-10s\033[0m  %-42s  %-18s  %s\n" "front" "dev|build|test|lint|format" "<app>"            "$(FRONT_APPS)"
	@printf "  \033[36m%-10s\033[0m  %-42s  %-18s  %s\n" "back"  "build|dev|test|tidy|clean" "<serviço>"        "$(BACK_SERVICES)"
	@printf "  \033[36m%-10s\033[0m  %-42s  %-18s  %s\n" "infra" "init|plan|apply|destroy|validate|output|fmt" "<env>"            "$(INFRA_ENVS)"
	@printf "  \033[36m%-10s\033[0m  %-42s  %-18s  %s\n" "local" "up|down|reset|logs|status" "<camada>"         "$(LOCAL_LAYERS)"
	@printf "  \033[36m%-10s\033[0m  %-42s  %-18s  %s\n" "test"  "—"                         "<suite[/subdir]>" "$(TEST_SUITES)"
	@echo ""
	@echo "  Exemplos:"
	@echo "    make front/build              builda todos os frontends"
	@echo "    make front/build/admin        builda só admin"
	@echo "    make front/dev/vitrine        dev server vitrine (:5174)"
	@echo "    make back/build/api           compila API Go → zip"
	@echo "    make back/dev/api             HTTP server local (:8080)"
	@echo "    make infra/plan/dev           terraform plan dev"
	@echo "    make infra/apply/prod         terraform apply prod"
	@echo "    make local/up                 sobe tudo (aws + stack + apps)"
	@echo "    make local/up/aws             sobe só LocalStack"
	@echo "    make local/logs/api           tail logs da api"
	@echo "    make test                     roda todos os testes"
	@echo "    make test/integration/api     roda testes de integração da API"
	@echo ""
	@echo "  Adicionar nova app:    mkdir frontend/novaapp   → make front/build/novaapp"
	@echo "  Adicionar novo env:    mkdir infra/terraform/environments/staging"
	@echo "                         → make infra/plan/staging"
	@echo "  Adicionar nova camada: criar local/docker-compose.xxx.yml"
	@echo "                         → make local/up/xxx"
	@echo ""
