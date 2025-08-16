SHELL := /bin/bash

.PHONY: up down logs lint typecheck test format precommit install

up:
	@echo "--> Starting infrastructure"

down:
	@echo "--> Stopping infrastructure..."

logs:
	@echo "--> Tailing logs from services..."


lint:
	@echo "--> Running linter..."
	ruff check .

typecheck:
	@echo "--> Running type checker..."
	mypy .

test:
	@echo "--> Running tests..."
	pytest

install:
	@echo "--> Installing dependencies from pyproject.toml"
	pip install -e ".[dev]"

precommit:
	@echo "--> Installing pre-commit hooks..."
	pre-commit install