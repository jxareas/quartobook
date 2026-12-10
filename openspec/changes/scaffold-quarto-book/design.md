## Context

The repository holds a placeholder README, `.gitignore`, `.gitattributes` and the OpenSpec and agent setup. There is no Quarto content yet. See proposal.md for why the template exists.

The sample chapters and the Boston housing dataset (506 rows, 13 columns, the ISLR2 version) are adapted from [jxareas/rapidbook](https://github.com/jxareas/rapidbook). That text has small errors that are fixed while adapting it: a missing space in "For instance,plot", stray `<br>` tags, a `## Histogram` heading that should be one level lower, a mention of vectors being covered in "Chapter 2", "12 variables" where the data has 12 predictors plus the response and an `align` environment nested inside `$$`. Its Linear Regression chapter also ends with an image captioned as Wilkinson-Rogers notation that actually shows a table of `lmer` mixed-effects syntax from a published paper. That section and the image are left out, and the notation is cited in the text instead.

Target versions are Quarto 1.10, R 4.6 and Python 3.14. Rendering also needs the R packages `knitr` and `rmarkdown` and Python's Jupyter, which are often missing even when R and Python are installed, so the task list checks for them first.

The current `.gitignore`, built from the JetBrains generator's R and Python templates, already ignores `docs/` and has no Quarto entries.

## Goals / Non-Goals

**Goals:**
- A copy of the repository renders with a single `quarto render` once the documented prerequisites are installed.
- An adopter changes the book's identity in `_quarto.yml` and its branding in `custom.scss`, and only touches chapter files to replace content.
- R and Python chapters are independent, so an adopter can delete either kind without breaking the other.

**Non-Goals:**
- Publishing to GitHub Pages and any CI workflow. These come in a later change.
- PDF, EPUB or Word output. Only HTML is configured and checked.
- Locking package versions with `renv` or a Python lock file.
- A dark theme.

## Decisions

### Write the files by hand instead of running `quarto create project book`
`quarto create` expects an empty or new folder, and its sample chapters would be replaced anyway. The files are written directly, using the defaults of a freshly generated book (project type, `references.qmd`, `index.qmd` as the Preface) as the reference.

### Output to `_book/` and ignore it
The default output folder is kept and ignored by git. Publishing will push rendered output to a `gh-pages` branch, so the source branch never holds HTML. The alternative, `output-dir: docs` with Pages serving that folder, puts large generated diffs in every pull request and clashes with the existing `docs/` ignore rule.

### Shared R setup in `_common.R`, loaded explicitly by each R chapter
Quarto renders every chapter in its own session, so nothing loaded in one chapter is visible in the next. Each R chapter starts with a hidden chunk that runs `source("_common.R")`. The file loads `ggplot2`, sets a fixed seed and sets the knitr chunk options (`comment = "#>"`, centred figures). Calling `set.seed()` at the start of every chapter makes each chapter reproducible on its own, whatever order chapters run in.

Alternatives considered:
- **A project `.Rprofile`.** It also runs in the user's interactive R console, it is invisible when reading a chapter, and a chapter can't be understood on its own.
- **Knitr options in `_quarto.yml`.** This works for chunk options but can't load packages or set a seed, so a separate R file would still be needed. Keeping all R setup in one file is simpler.

Only packages the samples use are loaded. Adopters add their own to `_common.R`.

### The Python chapter runs on Jupyter, not reticulate
`04-python.qmd` contains only Python chunks and sets `jupyter: python3` in its front matter, so Quarto runs it with Jupyter and R is not involved. Running it through knitr and `reticulate` would need R and a configured Python path just to render a Python-only chapter.

Python packages are listed in `requirements.txt` (`jupyter`, `pandas`, `matplotlib`), and the README installs them with `pip install -r requirements.txt`.

### `freeze: auto`, with `_freeze/` committed
`execute: freeze: auto` in `_quarto.yml` re-executes a chapter only when its source changes, and the stored results let a machine without R or Python, such as a future CI runner, render the book. `freeze: true` was rejected because it never re-runs a changed chapter during a full render, which would surprise an adopter. `freeze: false` was rejected because every render, including CI, would need the full R and Python setup.

### Theme: Bootstrap `cosmo` plus `custom.scss`
`format: html: theme: [cosmo, custom.scss]`. `custom.scss` imports Cormorant Garamond and DM Mono from Google Fonts. It defines four palette variables at the top (`$book-ink`, `$book-muted`, `$book-rule` and `$book-tint`) and points `$primary`, `$body-color`, `$link-color` and the font-family variables at them, each font with a system fallback stack. `cosmo` is a plain light base that suits a black and white palette. Setting fonts through `mainfont` in YAML was rejected: it can't load web fonts and would split branding between two files.

The look is editorial: black ink, white paper and greys, with no accent colour. An earlier version used a purple primary colour with Lato and Poppins, which read more like an app than a book. A first pass with only greys separated the parts of the page too little, so ink also marks structure: a rule under each page title, a bar on code blocks and the footer band. Cormorant Garamond has a small x-height, so the base size is raised to 1.2rem and the body weight to 500 to keep it readable on screens. It also defaults to old-style numerals, where a "1" looks like an "i" in section numbers, so the whole book uses lining numerals and tables also use tabular ones. DM Mono is set smaller than the text because it is much wider than the serif.

The fonts are loaded through cosmo's own `$web-font-path` variable instead of a separate `@import`, so the base theme's default font is never downloaded and an adopter can turn web fonts off by setting it to `false`.

The rest of `custom.scss` restyles Quarto's defaults towards a calmer book layout: semibold headings with grey numbers, spaced capital labels in both sidebars, a hairline beside the left sidebar, underlined ink links, italic figure captions, code and output boxes aligned to the text column and underlined previous and next links. These are rules on Quarto's existing classes, not template overrides, so they survive Quarto upgrades unless the class names change.

### Left sidebar label and source link
The "Table of contents" label and the "View book source" link come from the sidebar `header` and `footer` options under `book:`, so their text stays in `_quarto.yml`. Quarto 1.10 inserts the header above the book title. On screens 992 pixels and wider, where Quarto lays the sidebar out as a flex column, `custom.scss` uses CSS `order` to place the label between the search box and the chapter list. Below that width the sidebar is a slide-out menu and is left in Quarto's order.

Alternatives considered:
- **A CSS `::before` label.** Simpler, but the text would live in the theme file, where adopters would not look for it.
- **A custom sidebar template.** Full control, but it copies Quarto internals that change between releases.

The search placeholder is set with `language: search-text-placeholder`, which Quarto leaves empty by default.

### Numbered chapter files and `datasets/`
Chapter files carry numeric prefixes (`01-introduction-r.qmd` and so on) and data lives in `datasets/`. Chapter order comes from the `chapters:` list in `_quarto.yml`, so the prefixes don't control the book. They keep files sorted in editors and file explorers in the same order the reader sees them. Quarto's default of unprefixed names was rejected because the file list and the book order drift apart as chapters are added.

### Demonstrate cross-references, citations and callouts in the sample chapters
- **Figures:** the plots get `fig-` labels and captions. The text refers to at least one of them with `@fig-...`.
- **Equations:** the linear model equation gets `{#eq-linear-model}` and is referenced later in chapter 3. The `align` wrapper is removed, because a single line doesn't need it and nesting it inside `$$` breaks in LaTeX.
- **Sections:** the chapter 3 sections get `{#sec-...}` IDs, and multiple regression refers back to `@sec-simple-linear-regression`. Chapter 1's mention of vectors links to a vectors section in the same chapter.
- **Citations:** `references.bib` holds Wilkinson (2005) *The Grammar of Graphics*, Wickham (2016) *ggplot2*, Harrison and Rubinfeld (1978) for the Boston data, Wilkinson and Rogers (1973) for the notation, and James et al. (2021) *An Introduction to Statistical Learning*, which the chapter 3 walkthrough follows.
- **Callouts:** at least one `callout-note` or `callout-tip`, for example the closing "this is just a template" line in chapter 2.

### Git attributes for Quarto files
Add `text eol=lf` rules for `*.qmd`, `*.yml`, `*.yaml`, `*.scss`, `*.css`, `*.bib` and `*.txt`, and mark `_freeze/**` as `linguist-generated=true`. `.R` and `.Rproj` are already covered.

### RStudio project file without interpreter settings
`QuartoBook.Rproj` uses RStudio's standard options and leaves out `PythonPath`, `PythonType` and `PythonVersion`. Those hold the path to one person's Python install and would be wrong on every other machine.

## Risks / Trade-offs

- [Google Fonts needs network access and sends requests to Google] → Every font has a system fallback stack, so offline or blocked readers still get readable text. Adopters can remove the import in `custom.scss`.
- [`_freeze/` can fall out of date if someone commits a chapter change without rendering it] → The README says to render before committing. The future CI change can fail when frozen results are stale.
- [Python 3.14 is recent, and a package may not have a wheel for it yet] → `pandas` and `matplotlib` publish 3.14 wheels. If a package an adopter adds has none, the README suggests a virtual environment with Python 3.13.
- [The Jupyter kernel `python3` may not be registered] → Installing `jupyter` installs `ipykernel`, which provides `python3`. The task list checks this with `quarto check jupyter`.
- [Bundled data makes the repository larger] → The dataset is about 32 KB, which is acceptable for a template.

## Migration Plan

This is a new repository, so nothing is migrated in place. The change lands on `master` through a pull request from `feat/scaffold-project`. To roll back, revert the merge commit.
