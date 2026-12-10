# QuartoBook

A [Quarto](https://quarto.org) book template for R and Python. Copy it, replace the sample chapters with your own and keep the rest: the theme, shared setup, citations, cross-references and stored results already work.

## What you get

- A multi-page HTML book with search, numbered chapters and previous and next links, plus "Edit this page" and "View source" links back to GitHub.
- R chapters that each render in their own session from one shared setup file, `_common.R`.
- A Python chapter that runs through Jupyter, with no R involved.
- Stored execution results in `_freeze/`, so the book can be rebuilt without running R or Python again.
- Numbered figures and equations, links between sections, citations from `references.bib` and callout boxes, all shown in the sample chapters.
- An editorial black, white and grey theme with Cormorant Garamond and DM Mono, defined in one file, `custom.scss`.

## Prerequisites

The template is built and checked against these versions. Older R 4.x and Python 3.x releases will likely work but are not checked.

- [Quarto](https://quarto.org/docs/get-started/) 1.10 or later
- [R](https://cran.r-project.org/) 4.6 with the `knitr`, `rmarkdown` and `ggplot2` packages
- [Python](https://www.python.org/downloads/) 3.14 with the packages in `requirements.txt`, only for the Python chapter

Install the R packages from an R console:

```r
install.packages(c("knitr", "rmarkdown", "ggplot2"))
```

Install the Python packages from a terminal in the repository folder. A virtual environment is a good idea but not required:

```sh
pip install -r requirements.txt
```

Then check that Quarto finds both:

```sh
quarto check knitr
quarto check jupyter
```

## Preview and render

```sh
quarto preview   # serve the book locally and reload the browser when you save a file
quarto render    # build the whole book into _book/
```

To render a single chapter, pass its file name, for example `quarto render 02-descriptive-statistics.qmd`.

`execute: freeze: auto` in `_quarto.yml` re-runs a chapter only when its source changes and stores the results in `_freeze/`. Commit `_freeze/` together with the chapter changes that produced it, and render before you commit so the two stay in sync. `_book/` is build output and is ignored by git.

## Starting a new book

On GitHub, click **Use this template** to create a new repository from this one. Then edit these files:

| File | What to change |
|---|---|
| `_quarto.yml` | Title, subtitle, author, `repo-url`, `repo-branch` and the `chapters:` list |
| `custom.scss` | Colours (`$book-ink` and the greys below it) and fonts. Set `$web-font-path` to `false` to stop loading fonts from Google |
| `_common.R` | Packages and knitr options shared by every R chapter |
| `index.qmd` | The Preface |
| `0*.qmd` | The sample chapters: rewrite or delete them |
| `references.bib` | Your bibliography |
| `datasets/` | Data files the chapters read |

### Adding an R chapter

Create a new `.qmd` file, add it to `chapters:` in `_quarto.yml` and start it with a hidden chunk that loads the shared setup:

````markdown
# My Chapter {#sec-my-chapter}

```{r}
#| include: false
source("_common.R")
```
````

Each chapter renders in its own R session, so objects created in one chapter are not available in the next. Load data at the top of each chapter that needs it.

### Adding a Python chapter

Start the file with `jupyter: python3` in its front matter and use only Python code cells, as in `04-python.qmd`. Add any new packages to `requirements.txt`.

### Dropping Python

If your book does not use Python, delete `04-python.qmd`, its line in `_quarto.yml`, its bullet in `index.qmd`, its folder in `_freeze/` and `requirements.txt`. The book then renders with R alone.

## Repository layout

```
.
├── _quarto.yml                   # book configuration
├── _common.R                     # shared setup for R chapters
├── custom.scss                   # theme: colour and fonts
├── _external-links.html          # opens GitHub links in a new tab
├── index.qmd                     # Preface
├── 01-introduction-r.qmd         # sample chapters
├── 02-descriptive-statistics.qmd
├── 03-linear-regression.qmd
├── 04-python.qmd
├── references.qmd                # References page
├── references.bib                # bibliography
├── datasets/                     # data read by the chapters
├── _freeze/                      # stored execution results (committed)
├── requirements.txt              # Python packages
├── quartobook.Rproj              # RStudio project
└── openspec/                     # specs and change history
```
