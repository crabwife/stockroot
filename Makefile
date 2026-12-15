# BEGIN REPORT WIZARD
PYTHON ?= python3
.PHONY: report

report:
	cd ./j_report/src && $(PYTHON) -c 'import json; from pathlib import Path; scope = {"__name__": "__main__"}; [exec(compile("".join(cell["source"]), "report.ipynb", "exec"), scope) for cell in json.loads(Path("report.ipynb").read_text())["cells"]]'

LATEXMK ?= latexmk
.PHONY: paper

paper: report
	cd ./manuscript && $(LATEXMK) -pdf -interaction=nonstopmode -halt-on-error -outdir=build ./paper.tex
# END REPORT WIZARD
