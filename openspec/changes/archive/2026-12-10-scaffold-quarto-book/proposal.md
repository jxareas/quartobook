## Why

QuartoBook is a Quarto book template for starting new R and Python books from a working, good-looking base instead of an empty project. Its sample content and visual style draw on an earlier R Markdown and bookdown template ([jxareas/rapidbook](https://github.com/jxareas/rapidbook)), but it is a separate project built around Quarto. Right now the repository holds only a README, ignore files and the OpenSpec setup, so nothing can be rendered.

## What Changes

- Add a Quarto book project that renders to a multi-chapter HTML site with search, numbered chapters, edit and source links back to GitHub, and a bibliography.
- Add shared setup that every R chapter loads, so each chapter renders in its own session without depending on earlier chapters.
- Store execution results so the book can be rebuilt later, including in CI, without running R or Python again.
- Add three sample R chapters (Introduction to R, Descriptive Statistics, Linear Regression) with a bundled dataset.
- Add a short Python sample chapter that runs through Jupyter, showing that one book can mix R and Python chapters.
- Use the samples to show Quarto features a book author needs: figure, equation and section cross-references, citations and callouts.
- Give the book its own editorial look: black, white and grey with no accent colour, Cormorant Garamond for text and headings and DM Mono for code.
- Update `.gitignore` and `.gitattributes` for Quarto files, and add an RStudio project file.
- Rewrite the README to explain what the template is, what to install, how to preview and render, and what to edit when starting a new book.

Publishing to GitHub Pages and a CI workflow are not part of this change. They come in a later change.

## Capabilities

### New Capabilities

- `book-project`: How the book is configured, which chapters it contains and in what order, how it renders and previews, and how execution results are stored.
- `book-theme`: The visual identity of the rendered book: colours, fonts and code styling.
- `sample-content`: The sample chapters shipped with the template and the authoring features they demonstrate.
- `template-repository`: What a person who copies the template gets: documentation, version-control hygiene and the files they edit to make the book their own.

### Modified Capabilities

None. The repository has no existing specs.

## Impact

- **New files at the repository root:** `_quarto.yml`, `index.qmd`, four chapter files, `references.qmd`, `references.bib`, `_common.R`, `custom.scss`, `quartobook.Rproj`, `datasets/Boston.csv`, `requirements.txt` and the generated `_freeze/` folder.
- **Changed files:** `README.md`, `.gitignore` and `.gitattributes`.
- **Tools needed to render:** Quarto 1.10 or later. R 4.6 with the `knitr`, `rmarkdown` and `ggplot2` packages. Python 3.14 with `jupyter`, `pandas` and `matplotlib`, for the Python chapter only. These are the versions the template is built and checked against. Older R 4.x and Python 3.x releases are likely to work but are not checked.
