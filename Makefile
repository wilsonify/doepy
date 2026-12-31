PYTHON ?= python
SPHINXBUILD ?= $(PYTHON) -m sphinx
DOCS_DIR := docs
DOCS_OUT := docs/_build/html
DIST_DIR := dist

.PHONY: all docs package test check clean

all: docs package

docs:
	$(SPHINXBUILD) -q -b html $(DOCS_DIR) $(DOCS_OUT)
	$(PYTHON) -c "open('$(DOCS_OUT)/.nojekyll', 'w').close()"

package:
	$(PYTHON) -m build --no-isolation --outdir $(DIST_DIR)

test:
	$(PYTHON) -c "import doepy; from doepy import build; df = build.full_fact({'A': [1, 2], 'B': [3, 4]}); assert len(df) == 4, df; print('doepy smoke test passed')"

check: test
	$(PYTHON) -m compileall -q doepy

clean:
	rm -rf docs/_build $(DIST_DIR) build *.egg-info .pytest_cache __pycache__
