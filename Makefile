SHELL := /usr/bin/env bash

.PHONY: help validate lint test clean

help:
	@echo "Available commands:"
	@echo "  make validate  - Validate workflow YAML schemas"
	@echo "  make lint      - Run Python syntax checks and shell syntax checks"
	@echo "  make test      - Execute automated test suite"
	@echo "  make clean     - Clean temporary Python cache files"

validate:
	python3 scripts/validate_workflows.py

lint:
	python3 -m py_compile scripts/validate_workflows.py tests/test_validation.py examples/sample-caller/app.py examples/sample-caller/test_app.py
	bash -n scripts/healthcheck.sh

test:
	python3 -m pytest -v

clean:
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -exec rm -rf {} +
