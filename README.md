# About
This is a repository for my [personal webpage](https://rutar.org).
The site is built using the [Zola](https://www.getzola.org/documentation/getting-started/installation/) static content generator.
This site is hosted on Cloudflare.

## License

The code for this site is licensed under the [MIT License](LICENSE).
The content for this site is [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

## Building and Verification

This site is prepared for [Zola 0.23.6](https://github.com/getzola/zola/releases/tag/v0.23.6).

Run `just` to build the site and `just serve` to run a local preview.
The above commands require access to some data hosted in my private repositories.
You can run `zola serve` to run a local preview with the data missing.

### Build steps

The below steps are described in the [`Justfile`](/Justfile).
There are also python scripts, which require [`uv`](https://docs.astral.sh/uv/) to run.

1. Download all papers from the repositories specified in `data/papers.json` and `data/notes.json` by running `./scripts/releases.py`.
   The download location is hard-coded to `rutar-academic/<filename>` where `<filename>.pdf` is the URL in the `links` entry whose `name` is `pdf`.
   The files are downloaded to `static/papers` and `static/notes`.
2. Create `data/generated/` and run `./scripts/pdf_data.py` to write `pdf_data.json` for the site and `papers_extended.json` for the CV.
3. Generate the CV `.tex` file using [jinja](https://jinja.palletsprojects.com/en/3.1.x/) from the template [`cv/alex_rutar_cv.tex`](/cv/alex_rutar_cv.tex) by using `./scripts/cv.py`.
   A lot of the CV data is taken from various files in the [`data`](/data) directory.
   The generated template is copied to the file `build/alex_rutar_cv.tex`.
4. Compile the LaTeX file `build/alex_rutar_cv.tex` and copy the compiled PDF to `static/alex_rutar_cv.pdf`.
5. Generate the HTML files using `zola build`.
   The generated files are placed in the `public` directory.
