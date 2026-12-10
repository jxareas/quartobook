## 1. Prerequisites

- [x] 1.1 Install the R packages `smacof` and `ggrepel`, and verify that `packageVersion()` reports at least 2.1-7 and 0.9.8
- [x] 1.2 Add `scikit-learn`, `plotnine` and `adjustText` to `requirements.txt`, install it with `pip install -r requirements.txt`, and verify that all three import on Python 3.14 and that `quarto check jupyter` still reports a `python3` kernel

## 2. Shared setup, data and book skeleton

- [x] 2.1 Update `_common.R` to load `smacof` and `ggrepel` and set `theme_set(theme_classic(ink = "#1a1a1a"))` with a comment naming `$book-ink` in `custom.scss`, and add the matching comment in `custom.scss`. Verify that `Rscript -e 'source("_common.R")'` runs without errors and that a test `geom_point()` built with `ggplot_build()` has colour `#1a1a1a`
- [x] 2.2 Write `datasets/eurodist.csv` once with `write.csv(as.matrix(eurodist), "datasets/eurodist.csv")`, and verify that pandas reads it with `index_col=0` as a symmetric 21 by 21 table with a zero diagonal that matches `as.matrix(eurodist)`
- [x] 2.3 Rewrite `references.bib` with `wickham2016ggplot2` and the entries listed in design.md, each checked against the publisher's record with a DOI where one exists, and verify that every entry has an author, title and year
- [x] 2.4 Swap the samples: delete the four old chapter files, their `_freeze/` folders and `datasets/Boston.csv`; add the five chapter files from design.md as stubs with a title, a `sec-` ID and, for R chapters, the hidden setup chunk; set the chapter list in `_quarto.yml`; and rewrite the Preface bullets to reference the new chapters. Verify that `quarto render` succeeds with no warnings and that the sidebar order matches the `book-project` spec

## 3. Chapters

- [x] 3.1 Write `01-introduction.qmd` with the sections from design.md, numbered definitions of a dissimilarity and a similarity, the Minkowski distance as a numbered equation and a figure of its unit circles for λ = 1, 2 and ∞ drawn in ink with `coord_equal()`. Verify that `quarto render 01-introduction.qmd` succeeds and shows Definitions 1.1 and 1.2, a numbered equation and Figure 1.1
- [x] 3.2 Write `02-classical-mds.qmd` with the Young and Householder theorem and a proof block, the centring matrix written out as a matrix, double centring and the classical solution as numbered equations, the steps of classical scaling, `cmdscale()` on `eurodist` with every eigenvalue printed, an eigenvalue figure with negative ones in grey, a map oriented by the rule in design.md with `ggrepel` labels and a fixed seed, the additive constant and principal coordinates. Verify that the chapter renders, that Theorem 2.1 links to Definition 1.1, that the two goodness of fit measures print as 0.75 and 0.87 and that Stockholm is above Rome and Lisbon left of Athens
- [x] 3.3 Write `03-metric-mds.qmd` with raw stress and Stress-1 as numbered equations, the stress decomposition as an `aligned` derivation, the Guttman transform, a ratio `smacofSym()` fit to `eurodist` with its stress printed, a map rotated and oriented as in design.md and a Shepard diagram. Verify that the chapter renders with every equation and both figures numbered and that each citation appears on the References page
- [x] 3.4 Write `04-non-metric-mds.qmd` with the monotone constraint as a piecewise equation, disparities and monotone regression, the treatment of ties, an ordinal `smacofSym()` fit to `ekman` converted with `sim2diss()`, a colour circle whose points are filled by a folded wavelength helper with an ink outline and a Shepard diagram with the stepped fit. Verify that the chapter renders, that the colours lie on a circle in order of wavelength and that the helper's code is folded
- [x] 3.5 Write `05-python.qmd` with `jupyter: python3` and only Python cells: read `datasets/eurodist.csv`, show a five by five table of distances, run classical MDS in NumPy with links to the chapter 2 equations it implements, fit scikit-learn's `MDS` with a fixed `random_state` and every changed default stated, then draw the map with plotnine's `theme_classic()`, `coord_equal()` and `adjust_text`. Verify that the chapter renders without R, that the printed classical coordinates match chapter 2 to the printed precision and that the output has no warnings

## 4. Documentation

- [x] 4.1 Update `README.md`: the sample chapter description, the R packages in the prerequisites and the install line, the single-chapter render example, the layout tree and the "Dropping Python" steps for `05-python.qmd`, plus a line saying to render each R chapter on its own after editing `_common.R`. Verify that every command and file name in it exists in the repository

## 5. Whole-book checks

- [x] 5.1 Run `quarto render` at the root, and verify that it finishes without errors or warnings, that searching `_book/` for `?@` finds nothing and that `_freeze/` contains no absolute local paths
- [x] 5.2 Record hashes of every file under `_freeze/`, run `quarto render` again without changes, and verify that the hashes are unchanged and the log shows no code execution
- [x] 5.3 Delete the stored results of chapters 2 and 5, render each twice, and verify that the city labels in chapter 2 and the metric MDS configuration and stress in chapter 5 are identical both times
- [x] 5.4 Render the book with R and Python made unusable, as in the scaffold change, and verify that it renders from the stored results
- [x] 5.5 Delete `.quarto/`, render only `05-python.qmd`, and verify whether its links to chapter 2 resolve. If they do not, add the "render the whole book once first" line to the README
- [x] 5.6 Temporarily set aside `05-python.qmd` and its stored results, remove its chapter entry and Preface bullet, render with Python made unusable, verify that the render succeeds with no warnings, then restore all four
- [x] 5.7 Over HTTP, check the scenarios in the `book-project`, `book-theme` and `sample-content` specs: sidebar order and bold current chapter, the right sidebar on the road distances section, previous and next links on chapter 2, the edit link on the Metric multidimensional scaling page, search results for "stress", a link from chapter 5 to a chapter 2 equation opening in the same tab, the figure style on every figure and the fonts. Take desktop and 600 pixel screenshots of each chapter and verify that equations, definitions, theorems and figures display correctly
- [x] 5.8 Run `openspec validate replace-samples-with-mds-chapters --strict`, and verify that it passes
