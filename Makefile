MAIN ?= resume.tex
OUT_DIR ?= build

.PHONY: build shell clean watch

build:
	docker compose run --rm latex latexmk -xelatex -interaction=nonstopmode -file-line-error -outdir=$(OUT_DIR) $(MAIN)

watch:
	docker compose run --rm latex latexmk -pvc -view=none -xelatex -interaction=nonstopmode -file-line-error -outdir=$(OUT_DIR) $(MAIN)

shell:
	docker compose run --rm latex bash

clean:
	docker compose run --rm latex latexmk -C -outdir=$(OUT_DIR) $(MAIN)
