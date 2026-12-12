# Build the API pages from openapi.yaml with the api-docs-template skill.
SK ?= $(HOME)/.hermes/skills/software-development/api-docs-template
PY ?= python3

.PHONY: all lint docs readme readme-text description
all: lint docs readme readme-text description

lint:
	$(PY) $(SK)/scripts/lint_wording.py openapi.yaml --strict

docs:
	$(PY) $(SK)/scripts/build_docs.py openapi.yaml -o docs/index.html

# README.md: the header card, then the API cards, then docs/tools.md as real text (the command-line tool and the shortcuts).
readme:
	$(PY) $(SK)/scripts/build_readme.py openapi.yaml -o README.md --footer docs/tools.md

readme-text:
	$(PY) $(SK)/scripts/build_readme.py openapi.yaml -o docs/api-text.md --style text --docs-url index.html

# The GitHub repository description. This prints it.
description:
	@$(PY) $(SK)/scripts/repo_description.py openapi.yaml
