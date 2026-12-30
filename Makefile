# Run `make` (or `make help`) to list the targets.
.DEFAULT_GOAL := help
.PHONY: help setup fmt lint typecheck test check github

VISIBILITY ?= public

help: ## List targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  %-10s %s\n", $$1, $$2}'

setup: ## Install dependencies into .venv
	uv sync

fmt: ## Apply safe lint fixes, then format
	uv run ruff check --fix .
	uv run ruff format .

lint: ## Check lint rules and formatting
	uv run ruff check .
	uv run ruff format --check .

typecheck: ## Type-check src and tests
	uv run mypy

test: ## Run the tests
	uv run pytest

check: lint typecheck test ## Everything CI runs

github: ## Create the GitHub repo and push (once; VISIBILITY=public to override)
	gh repo create flink-rightsizing-framework --$(VISIBILITY) --source . --remote origin --push
