## Why

The sample chapters show that R and Python code runs in the book, but they show little of what a statistics book needs most from Quarto: typeset mathematics and good plots. Replacing them with a short book on multidimensional scaling (MDS) puts equations, theorems and figures in every chapter, so an adopter sees those features in use before writing their own.

## What Changes

- Replace the four sample chapters and the Boston housing data with five short chapters on MDS: an introduction, principal coordinates analysis (also called classical MDS), metric MDS, non-metric MDS and applied MDS in Python.
- Keep each chapter short. The chapters exist to show Quarto features, not to teach MDS in full.
- Show how Quarto typesets mathematics: inline and display equations, numbered equations, multi-line derivations, matrices and piecewise definitions, plus numbered definitions and theorems that other chapters can link to.
- Give every figure one classic look that matches the page: white background, axis lines without a grid, ink marks and text. R figures use ggplot2's classic theme, set once for every chapter, and the Python figure uses plotnine with the same theme so R and Python figures look alike.
- Use data that comes with R and its packages, plus one small distance table for the Python chapter so that it still runs without R.
- Replace the bibliography with published works on MDS.
- Update the Preface, the README and the scenarios in other specs that name the old chapters.

## Capabilities

### New Capabilities

None.

### Modified Capabilities

- `sample-content`: The Introduction to R, Descriptive Statistics and Linear Regression chapters are replaced by four MDS chapters, and the Python chapter becomes Applied MDS in Python. A new requirement covers mathematical notation, and the cross-reference and citation requirements change to match the new chapters.
- `book-project`: The chapter order changes, and the scenarios that name old chapters are rewritten for the new ones.
- `book-theme`: A new requirement sets the look of figures. The branding requirement now also covers where the figure style is set, and the scenarios that name old chapters are rewritten for the new ones.

## Impact

- **Content:** every sample chapter and its stored results are replaced, and the Boston housing data is removed. The page theme and the book configuration stay the same apart from the chapter list.
- **Dependencies:** R gains `smacof`, which fits MDS models and includes the colour data used in the non-metric chapter, and `ggrepel`, which keeps labels on maps from overlapping. Python gains `scikit-learn`, `plotnine` and `adjustText`, which does the same job for the Python map. All of them install on R 4.6 and Python 3.14.
- **Adopters:** anyone who copied the template before this change is unaffected. New adopters delete the MDS chapters the same way they deleted the old samples.
