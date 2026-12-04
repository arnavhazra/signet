.PHONY: setup dev lint typecheck test eval smoke build audit

setup:
	python3 -m pip install --user uv
	uv venv --python 3.12 .venv
	uv pip install --python .venv/bin/python -r runtime/requirements.txt pytest ruff
	cd web && npm ci

dev:
	@echo "Run runtime: .venv/bin/uvicorn app.main:app --reload --app-dir runtime"
	@echo "Run console: cd web && npm run dev"

lint:
	.venv/bin/ruff check --config runtime/ruff.toml runtime/app runtime/tests

typecheck:
	cd web && npm run build

test:
	cd runtime && ../.venv/bin/python -m pytest -q tests

eval:
	cd runtime && ../.venv/bin/python -m pytest -q tests/test_demo_account.py

smoke: typecheck
	cd web && npx playwright test --list >/dev/null

build:
	cd web && npm run build

audit:
	cd web && npm audit --audit-level=high
