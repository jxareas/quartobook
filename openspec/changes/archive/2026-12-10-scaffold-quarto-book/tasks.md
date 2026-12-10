## 1. Prerequisites

- [x] 1.1 Install the R packages `knitr`, `rmarkdown` and `ggplot2`, and verify that `quarto check knitr` reports versions for both `knitr` and `rmarkdown`
- [x] 1.2 Add `requirements.txt` listing `jupyter`, `pandas` and `matplotlib`, install it with `pip install -r requirements.txt`, and verify that `quarto check jupyter` reports Jupyter and a `python3` kernel

## 2. Repository setup

- [x] 2.1 Add a Quarto block to `.gitignore` (`/.quarto/`, `/_book/`, `**/*.quarto_ipynb`), and verify that `git check-ignore -v` matches `_book/index.html`, `.quarto/x` and `a.quarto_ipynb` but not `_freeze/x.json`
- [x] 2.2 Add LF rules to `.gitattributes` for `*.qmd`, `*.yml`, `*.yaml`, `*.scss`, `*.css`, `*.bib` and `*.txt`, plus `_freeze/** linguist-generated=true`, and verify with `git check-attr eol -- a.qmd` (prints `lf`) and `git check-attr linguist-generated -- _freeze/a/b.json` (prints `true`)
- [x] 2.3 Add `quartobook.Rproj` with standard RStudio options and no Python path settings, and verify the file exists and contains no `Python` lines

## 3. Book configuration

- [x] 3.1 Write `_quarto.yml`: book project with `_book` output, title "QuartoBook", author "Jonathan Areas", date, `repo-url` `https://github.com/jxareas/quartobook` on branch `master` with edit and source actions, search and page navigation, the chapter list from the `book-project` spec, `references.bib` as the bibliography, the `cosmo` + `custom.scss` HTML theme with table of contents and code copy, and `execute: freeze: auto`. Verify that `quarto inspect` succeeds and lists the files in the specified order
- [x] 3.2 Write `_common.R` that loads `ggplot2`, sets a fixed seed and sets knitr options (`comment = "#>"`, centred figures), and verify that `Rscript -e 'source("_common.R")'` runs without errors
- [x] 3.3 Write `custom.scss` with the Google Fonts import, `$primary: #4E11A8`, `$link-color: $primary` and Lato, Poppins and DM Mono font stacks with system fallbacks, and verify it compiles during the first chapter render in 4.3
- [x] 3.4 Write `references.bib` with the five works from design.md and `references.qmd` with an unnumbered References heading and the bibliography placeholder, and verify each BibTeX entry has an author, title and year

## 4. Content

The sample text and dataset are adapted from the `master` branch of https://github.com/jxareas/rapidbook.

- [x] 4.1 Download `datasets/Boston.csv` from that repository into the same path here, and verify that it has 506 data rows and 13 columns
- [x] 4.2 Write `index.qmd` as the unnumbered Preface explaining what QuartoBook is and that the samples are meant to be replaced, and verify that `quarto render index.qmd` succeeds
- [x] 4.3 Write `01-introduction-r.qmd` from the sample Introduction to R chapter: add the hidden `_common.R` chunk, convert chunk options to `#|` comments, remove the `<br>` tags, fix "For instance,plot", give the vectors part a `sec-` ID and replace the "Chapter 2" mention with a reference to it. Verify that `quarto render 01-introduction-r.qmd` succeeds and shows the scatter plot
- [x] 4.4 Write `02-descriptive-statistics.qmd` from the sample Descriptive Statistics chapter: add the hidden setup chunk, demote "Histogram" to `###`, give every plot a `fig-` label and caption, reference at least one figure in the text, cite Wilkinson (2005) and Wickham (2016), and turn the closing "this is just a template" line into a callout. Verify that `quarto render 02-descriptive-statistics.qmd` succeeds and shows six numbered figures
- [x] 4.5 Write `03-linear-regression.qmd` from the sample Linear Regression chapter: add the hidden setup chunk, remove the `align` wrapper and label the model equation `eq-linear-model`, add `sec-` IDs and a back-reference from multiple regression to simple regression, drop the mislabelled notation image and its section, label both fitted-line plots with `fig-` IDs, correct "12 variables" to 12 predictors, and cite Harrison and Rubinfeld (1978), Wilkinson and Rogers (1973) and James et al. (2021). Verify that `quarto render 03-linear-regression.qmd` succeeds with the equation and both figures numbered
- [x] 4.6 Write `04-python.qmd` with `jupyter: python3` in its front matter: load `datasets/Boston.csv` with pandas, print `describe()` and plot `medv` against `lstat` with matplotlib. Verify that `quarto render 04-python.qmd` succeeds and the plot appears

## 5. Whole-book checks

- [x] 5.1 Run `quarto render` at the root, and verify that it finishes without errors or warnings, that `_book/` contains index, chapter and references pages, and that searching `_book/` for `?@` finds nothing
- [x] 5.2 Record hashes of every file under `_freeze/`, run `quarto render` again without changes, and verify the hashes are unchanged and the log shows no code execution
- [x] 5.3 Run `quarto render` with R and Python made unusable (`R_LIBS_USER` set to an empty folder so knitr is missing, and `PYTHONHOME` set to a path that does not exist), and verify that the book still renders from the stored results. `QUARTO_R` and `QUARTO_PYTHON` are not enough for this check, because Quarto falls back to finding R and Python on its own
- [x] 5.4 Temporarily set aside `04-python.qmd` and `_freeze/`, remove the chapter from the chapter list and its bullet from the Preface, render with `PYTHONHOME` set to a path that does not exist, verify the render succeeds with no warnings, then restore all four
- [x] 5.5 In `quarto preview`, check the sidebar order, `#4E11A8` links, the three fonts, the code copy button, the edit link on the Linear Regression page, search results for "regression", clicking a figure reference and a citation, and live reload after editing a chapter
- [x] 5.6 Run `git status` after rendering, and verify that `_book/`, `.quarto/` and `*.quarto_ipynb` are absent while `_freeze/` changes are listed

## 6. Documentation

- [x] 6.1 Rewrite `README.md` with what QuartoBook is, prerequisites and install commands (Quarto 1.10 or later, R 4.6 with its packages, Python 3.14 with `requirements.txt`), preview and render commands, the files to edit when starting a new book (`_quarto.yml`, `custom.scss`, `_common.R`, chapter files), how to drop the Python chapter, a note to render before committing, and the repository layout. Verify that every command in it matches the ones used in this task list
- [x] 6.2 Run `openspec validate scaffold-quarto-book --strict`, and verify that it passes

## 7. Theme polish

- [x] 7.1 Restyle headings, body line height, code output, right sidebar, previous and next links and add a purple footer in `custom.scss` and `_quarto.yml`, and verify in a desktop screenshot that each matches the `book-theme` spec
- [x] 7.2 Add the "Table of contents" sidebar header, "View book source" sidebar footer and "Search" placeholder, order the left sidebar with CSS on wide screens, and verify in a desktop screenshot that the sidebar matches the `book-theme` spec and in a 600 pixel screenshot that the page fits without horizontal scrolling
- [x] 7.3 Run `quarto render` and `openspec validate scaffold-quarto-book --strict`, and verify that both pass with no warnings
- [x] 7.4 Replace the purple theme with an editorial one: Cormorant Garamond with lining numerals, DM Mono for code, black, white and grey colours, spaced capital sidebar labels, a hairline beside the left sidebar, ink rules under page titles, light grey hairlines above sections, an ink bar on code blocks, underlined previous and next links, an ink footer band and ink points in the Python chapter plot. Verify in desktop and 600 pixel screenshots that it matches the `book-theme` spec, and that `quarto render` and `openspec validate scaffold-quarto-book --strict` pass with no warnings
- [x] 7.5 Open external links in a new tab with `link-external-newwindow`, and cover the links Quarto leaves out ("Edit this page", "View source" and the sidebar GitHub icon) with a script in `_external-links.html`. Verify over HTTP that every external link on four pages opens in a new tab and no internal link does
