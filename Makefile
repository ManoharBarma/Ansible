.PHONY: help install deploy test clean

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

install: ## Install Ansible dependencies
	ansible-galaxy collection install -r requirements.yml

deploy: ## Deploy K3s cluster
	./scripts/deploy.sh

test: ## Run basic syntax check
	ansible-playbook --syntax-check playbooks/install_k3s.yml

clean: ## Clean up temporary files
	find . -name "*.retry" -delete
	find . -name "*.log" -delete