branch := `git rev-parse --abbrev-ref HEAD`

public: cv
    if [ "{{branch}}" = "master" ]; then zola build; else zola build -u "https://{{branch}}.rutar.pages.dev" --drafts; fi

build: public

check: public
    uvx ruff check scripts
    uvx ruff format scripts --check
    uvx html5validator --root public/ --show-warnings --format gnu -ll

releases:
    ./scripts/releases.py

cv: data
    ./scripts/cv.py
    latexmk -pdf -interaction=nonstopmode -silent -Werror -file-line-error -cd build/alex_rutar_cv.tex
    mv build/alex_rutar_cv.pdf static/

data: releases
    mkdir -p data/generated
    ./scripts/pdf_data.py

serve: cv
    zola serve

refresh:
    gh workflow run publish.yaml

clean:
	rm -rf public
	rm -rf build
	rm -f data/generated/pdf_data.json data/generated/papers_extended.json

clean_all: clean
	rm -rf static/alex_rutar_cv.pdf
	rm -rf static/papers
	rm -rf static/notes
