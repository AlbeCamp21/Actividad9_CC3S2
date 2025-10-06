VENV=.venv
PY=$(CURDIR)/$(VENV)/bin/python
PIP=$(VENV)/bin/pip
PYTEST=$(VENV)/bin/pytest

.PHONY: venv deps test_all test_unit cov clean

venv:
	python -m venv $(VENV)

deps: venv
	$(PIP) install -r requirements.txt

# Ejecuta pytest en cada sub-actividad
test_all: deps
	cd soluciones/aserciones_pruebas   && $(PY) -m pytest -q || exit 1
	cd soluciones/pruebas_pytest       && $(PY) -m pytest -q || exit 1
	cd soluciones/pruebas_fixtures     && $(PY) -m pytest -q || exit 1
	cd soluciones/coverage_pruebas     && $(PY) -m pytest --cov=models --cov-report term-missing -q || exit 1
	cd soluciones/factories_fakes      && $(PY) -m pytest -q || exit 1
	cd soluciones/mocking_objetos      && $(PY) -m pytest -q || exit 1
	cd soluciones/practica_tdd         && $(PY) -m pytest -q || exit 1

# Atajo para correr sólo unidad si decides marcar tests con -m "unit"
test_unit:
	cd soluciones && $(PYTEST) -m "unit" -q

# Cobertura sólo para coverage_pruebas (puedes extender a otras)
cov:
	cd soluciones/coverage_pruebas && $(PY) -m pytest --cov=models --cov-report term-missing -q

clean:
	rm -rf .pytest_cache **/__pycache__ htmlcov .coverage