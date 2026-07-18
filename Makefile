.PHONY: test lint format install

test:
	tests/run_suite.sh

lint:
	@command -v shellcheck >/dev/null 2>&1 && shellcheck scripts/*.sh || echo "shellcheck not installed, skipping"
	@command -v yamllint >/dev/null 2>&1 && yamllint config/ || echo "yamllint not installed, skipping"

format:
	@echo "No auto-formatters configured. Ensure .editorconfig is applied."

install:
	@echo "Run ./install.sh <product-name> [base-dir] to bootstrap a workspace."
