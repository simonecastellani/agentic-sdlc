.PHONY: test lint format

test:
	tests/run_suite.sh

lint:
	@if command -v shellcheck >/dev/null 2>&1; then shellcheck bin/ai-sdlc tests/*.sh $$(find skills -type f -name '*.sh' -print); else echo "shellcheck not installed, skipping"; fi
	@if command -v yamllint >/dev/null 2>&1; then yamllint config/; else echo "yamllint not installed, skipping"; fi

format:
	@echo "No auto-formatters configured. Ensure .editorconfig is applied."
