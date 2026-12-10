## Context

The book has four sample chapters: three R chapters that load `_common.R` in a hidden chunk and a Python chapter that runs on Jupyter. Their stored results sit in `_freeze/`, and two of them read `datasets/Boston.csv`. `_common.R` loads only `ggplot2`, and the Python chapter plots with matplotlib. See proposal.md for why the samples are replaced.

What is available today:

- R 4.6 with ggplot2 4.0.5. Since ggplot2 4.0, complete themes take an `ink` argument, and geoms take their default colour from it. `smacof` 2.1-7 and `ggrepel` 0.9.8 are on CRAN but not installed.
- Python 3.14 with NumPy, pandas and matplotlib. scikit-learn 1.10.0, plotnine 0.15.9 and adjustText 1.4.0 publish wheels that install on Python 3.14 but are not installed.
- R's `eurodist` holds road distances in kilometres between 21 European cities, taken from Crystal (1990). Its classical solution has 11 positive and 9 negative eigenvalues, so the distances are not Euclidean. The first two eigenvalues make up 75% of the sum of the absolute eigenvalues and 87% of the sum of the positive ones. That makes it a good example for both the classical solution and the additive constant.
- `smacof` includes `ekman`, Ekman's (1954) similarities between 14 colours named by their wavelength, from 434 to 674 nm.

## Goals / Non-Goals

**Goals:**
- Every R chapter has at least one numbered equation and one figure. The Python chapter links to the equations it implements and draws one figure.
- Chapters stay short: two to four sections each, readable in a few minutes.
- One data set, `eurodist`, runs through the classical, metric and Python chapters, so a reader sees the same map from three methods.

**Non-Goals:**
- A full treatment of MDS. Proofs beyond one short sketch, individual differences scaling, unfolding, ALSCAL and maximum likelihood MDS are left out.
- Changes to the page theme. If theorem or definition blocks need styling, that is a later change.
- PDF output. Equations are checked in HTML only.
- A shared setup file for Python. There is one Python chapter, so it sets its own figure theme.

## Decisions

### MDS as the sample topic
MDS needs linear algebra (double centring and eigendecomposition) and optimisation (stress and majorization), and its results are pictures, maps of points. Equations and figures support each other in every chapter.

Alternatives considered:
- **Add maths to the old chapters.** Introduction to R and Descriptive Statistics have little natural maths, so equations there would be decoration.
- **A page that only shows maths syntax.** It shows the markup but not how equations, code and figures work together in a statistics chapter.

### Chapters
File names keep the numbered prefixes from the scaffold. Each chapter's heading gets a `sec-` ID used by the Preface.

| File | Heading / sidebar label | Sections | Maths | Figures |
|---|---|---|---|---|
| `01-introduction.qmd` | Multidimensional scaling | from distances to a map, dissimilarities and similarities, measuring distance, types of multidimensional scaling | definitions of a dissimilarity and a similarity, the Minkowski distance | road distances as a grey heatmap, unit circles of the Minkowski distance for λ = 1, 2 and ∞, one transformation of each kind |
| `02-classical-mds.qmd` | Principal coordinates analysis (PCoA) / Principal coordinates analysis | classical multidimensional scaling, road distances in Europe, the additive constant, principal coordinates and principal components | the Young and Householder theorem with a proof sketch, the centring matrix written out, B = HAH and X = VΛ^½ | eigenvalues, map, eigenvalue shares with and without the additive constant, iris principal coordinates |
| `03-metric-mds.qmd` | Metric multidimensional scaling / Metric MDS | stress, SMACOF, road distances again | raw stress, Stress-1, the stress decomposition as an aligned derivation, the Guttman transform | Stress-1 by number of dimensions, Stress-1 by SMACOF iteration, map, Shepard diagram |
| `04-non-metric-mds.qmd` | Non-metric multidimensional scaling / Non-metric MDS | disparities and monotone regression, ties, Ekman's colours | the monotone constraint as a piecewise definition, stress with disparities | monotone regression on ten pairs, colour circle, Shepard diagram with a stepped fit |
| `05-python.qmd` | Applied multidimensional scaling in Python / Applied MDS in Python | classical MDS with NumPy, SMACOF with scikit-learn, a map with plotnine | links to the equations of chapter 2 | map |

Each chapter has at least one callout, such as a note on why road distances are not Euclidean.

Chapter headings spell out the full title, while the sidebar uses a shorter label: chapter 2 drops "(PCoA)" and chapters 3 to 5 write MDS instead of multidimensional scaling. Their entries in `_quarto.yml` are written as `href` plus `text`, and Quarto uses that text, with the chapter number, in the sidebar, the previous and next links and the title bar on narrow screens. The page heading and the browser tab keep the full title.

The chapter 2 file name and its `sec-classical-mds` ID keep the other name of the method, classical MDS, which the chapter introduction gives.

### Mathematics with Quarto's built-in features
- Display equations use `$$ ... $$ {#eq-...}`, so Quarto numbers them by chapter and `@eq-...` links to them from any chapter.
- Multi-line derivations use `aligned` inside a single `$$` block, which works in both MathJax and LaTeX. An `align` environment inside `$$` breaks in LaTeX.
- Definitions and theorems use Quarto's `::: {#def-...}` and `::: {#thm-...}` divs with a title, and the proof uses a `::: {.proof}` div. Quarto numbers them and resolves `@def-...` and `@thm-...` across chapters.
- MathJax, Quarto's default for HTML, renders the maths. KaTeX was rejected: it is faster but covers less of LaTeX. Switching away from the default also adds configuration an adopter would have to understand.
- No custom LaTeX macros. `\newcommand` saves little in five short chapters and hides the notation from someone reading the source.

### Figure style
`_common.R` sets the theme for every R figure with `theme_set(theme_classic(ink = "#1a1a1a"))`, plus a base size. The `ink` argument colours text, axis lines and the default colour of every geom, so chapters never repeat colours. Secondary marks, such as negative eigenvalues and the points of a Shepard diagram, use the theme's muted grey `#6b6b6b`. Both colours repeat `$book-ink` and `$book-muted` from `custom.scss`, because R cannot read SCSS variables. A comment in each file names the other.

The Python chapter sets plotnine's `theme_classic()` with the same two colours at its top. Matplotlib with hand-set styling was rejected: matching the classic theme takes more code than the chapter's subject, and the result would still differ in small ways from the R figures.

Figures use the graphics device's default sans-serif font. The book's Cormorant Garamond would have to be installed on every machine that renders. A generic serif maps to a different font on Windows, macOS and Linux, so stored figures would change with whoever rendered last.

Maps of MDS configurations use `coord_equal()` in both R and plotnine, because a configuration only means something when both axes share one scale. City labels use `ggrepel::geom_text_repel()` in R and plotnine's `adjust_text` option, which needs `adjustText`, in Python, so labels in the crowded middle of the map (Brussels, Calais and Cologne) do not overlap.

### Map orientation
MDS fixes a configuration only up to rotation and reflection, and the sign of each eigenvector depends on the linear algebra library R or NumPy was built with. SMACOF and scikit-learn configurations are first rotated to their principal axes. Every map then flips the sign of an axis when needed so that Stockholm is above Rome and Lisbon is left of Athens. The flips are worked out from the fitted coordinates, not hardcoded, so the map is the right way round on any machine. The Python chapter applies the same rule, which is what lets its classical coordinates match the R chapter's.

### Ekman colour figure
This figure is in colour because colour is its subject. Each point is filled with an approximate display colour for its wavelength, worked out by a short helper that interpolates between the hues of the visible spectrum. Points have a thin ink outline so the yellows stay visible on white. The helper's chunk uses `code-fold: true`, so it does not interrupt the text but readers can open it.

### Colour for groups
Shapes alone made the three iris species hard to tell apart, so figures may also use colour to separate up to three groups. `_common.R` defines `book_groups`: deep blue `#1c5c9c`, burnt orange `#cc6a28` and teal `#16917a`. They are muted to suit the editorial look but saturated enough not to read as grey. A palette validator, run with every pair in play as a scatter plot needs, passes all of its checks for them: the worst pair is ΔE 10.2 under simulated red-green colour blindness and 18.5 under normal vision, and each colour has at least 3:1 contrast on white. Groups that overlap get the two most different colours, blue and orange. Points keep a distinct shape per group and a thin white edge, so the figure reads in print and where points overlap.

Alternatives considered:
- **`photobiology::w_length2rgb()`.** More accurate, but a large dependency for one figure.
- **A rainbow palette by rank.** Shows the order but assigns hues by position rather than wavelength, so the colours would not match the data.

### Data
- The R chapters use `eurodist` from base R and `ekman` from `smacof`, so nothing is downloaded.
- Ekman's similarities are turned into dissimilarities as one minus the similarity, using `smacof::sim2diss()`.
- The Python chapter reads `datasets/eurodist.csv`: the 21 by 21 distance matrix with city names in the header row and the first column. It is written once from R with `write.csv(as.matrix(eurodist), "datasets/eurodist.csv")`, and the chapter says where the numbers come from. Rendering never regenerates it, so the Python chapter never needs R. Computing distances in Python from city coordinates was rejected: those would be straight-line Euclidean distances, and the results could not be compared with the R chapters.
- `datasets/Boston.csv` is deleted. The `datasets/` folder stays for the CSV.

### Reproducibility
- `cmdscale()` is deterministic, and `smacofSym()` starts from the classical solution by default, so the R fits give the same result every time.
- ggrepel nudges labels at random, so every call gets a fixed `seed`.
- scikit-learn 1.10's `MDS` starts from the classical solution by default, but earlier releases started from random configurations. The chapter states `init`, `n_init`, `random_state`, `metric_mds` and `metric="precomputed"` explicitly, so the fit does not change with the release and no warnings reach the output. Without `metric="precomputed"`, scikit-learn treats the rows of a distance matrix as data points and warns.
- adjustText stops after one second when given no limit, so the Python map came out differently from run to run and from machine to machine. The chapter passes `iter_lim` instead, which makes the label layout depend only on the data.
- The `set.seed()` call in `_common.R` stays for any other random draws.
- Jupyter gives each cell a new random ID on every run, so re-rendering the Python chapter changes those IDs in its stored results even when the output is identical. This is harmless and left as is.

### Bibliography
`references.bib` keeps `wickham2016ggplot2` and drops the four entries that only the old chapters cited, since Quarto lists only cited works. New entries:
- Torgerson (1952), Young and Householder (1938), Gower (1966), Mardia, Kent and Bibby (1979) and Cailliez (1983) for classical scaling, principal coordinates and the additive constant
- Kruskal (1964a, 1964b), de Leeuw (1977) and Borg and Groenen (2005) for stress, non-metric MDS and SMACOF
- de Leeuw and Mair (2009) for the `smacof` package and Pedregosa et al. (2011) for scikit-learn
- Ekman (1954) and Crystal (1990) for the data

Each entry is checked against the publisher's record and carries a DOI where one exists.

### Swapping the samples in one step
The commit that switches the chapter list also deletes the four old chapter files, their `_freeze/` folders and `datasets/Boston.csv`. It adds the five new chapters as stubs with a title, an ID and the setup chunk. Every commit on the branch therefore renders. Later commits fill in one chapter each. The Preface bullets and the README prerequisites, layout and "Dropping Python" steps are rewritten for the new files.

## Risks / Trade-offs

- [The ink and grey colours are defined twice: in `custom.scss` for pages, and in `_common.R` and the Python chapter for figures] → Comments in each file point to the others. Reading SCSS variables from R or Python would need extra tooling.
- [`freeze: auto` does not track `_common.R`, so a full render after a figure style change reuses the old figures] → Rendering a chapter on its own always executes it. The README gains a line saying to do that after editing `_common.R`.
- [Cross-chapter references resolve from an index Quarto keeps in the ignored `.quarto/` folder, so rendering only the Python chapter on a fresh clone may leave its links to chapter 2 unresolved] → The task list checks this. If it happens, the README tells adopters to render the whole book once first.
- [MathJax loads from a CDN, so readers without network access see raw TeX] → The same trade-off as the web fonts, accepted for a template.
- [Maths is set in MathJax's TeX font, not Cormorant Garamond] → TeX's font is the convention for maths and sits well next to a serif text face. Matching fonts would need MathJax font configuration, which is out of scope.
- [scikit-learn changes `MDS` defaults between releases] → Explicit arguments, and the task list checks the render log for warnings.
- [Adopters install two more R packages and three more Python packages] → Only the sample chapters use them, and the README says they go when the samples go.
- [The wavelength colours are approximate] → The caption says so. The figure's job is to make the colour circle recognisable, not to reproduce the original stimuli.

## Migration Plan

The change lands on `master` through a pull request from `feat/multidimensional-scaling`. Adopters who copied the template earlier keep their copy. To roll back, revert the merge commit, which restores the old chapters and their stored results.

## Open Questions

- The base font size of figures, chosen by comparing screenshots with the body text.
