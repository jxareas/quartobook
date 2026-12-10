## ADDED Requirements

### Requirement: Multidimensional scaling chapter
The book SHALL include a Multidimensional scaling chapter that explains what MDS does, defines dissimilarities and similarities, presents the Minkowski family of distances with a figure that compares them and contrasts metric with non-metric MDS.

#### Scenario: Reading the chapter
- **WHEN** a reader opens the Multidimensional scaling chapter
- **THEN** they see numbered definitions of a dissimilarity and a similarity, the Minkowski distance as a numbered equation and a figure that compares the unit circles of three Minkowski distances

### Requirement: Principal coordinates analysis chapter
The book SHALL include a Principal coordinates analysis chapter that opens by naming classical multidimensional scaling as another name for the method, states the Young and Householder theorem, derives the double-centred matrix of scalar products, lists the steps of classical scaling, applies them to road distances between European cities, explains the additive constant and relates PCoA to principal component analysis.

#### Scenario: Reading the chapter
- **WHEN** a reader opens the Principal coordinates analysis chapter
- **THEN** the theorem is shown as a numbered theorem block, the eigenvalues are printed and plotted with the negative ones set apart and the cities are drawn as a labelled map

#### Scenario: Reading the map
- **WHEN** a reader looks at the map of European cities
- **THEN** Stockholm is above Rome and Lisbon is to the left of Athens, as on a geographic map

### Requirement: Metric multidimensional scaling chapter
The book SHALL include a Metric multidimensional scaling chapter that defines raw stress and Stress-1, presents the SMACOF algorithm with its majorization step and Guttman transform, fits metric MDS to the same road distances as the classical chapter and reports the stress of the fit.

#### Scenario: Reading the chapter
- **WHEN** a reader opens the Metric multidimensional scaling chapter
- **THEN** the stress measures are shown as numbered equations and the stress decomposition as a multi-line derivation
- **AND** the fit is shown as a map of the cities and a Shepard diagram of fitted distances against road distances

### Requirement: Non-metric multidimensional scaling chapter
The book SHALL include a Non-metric multidimensional scaling chapter that explains the monotone constraint, disparities, monotone regression and the treatment of ties. The chapter SHALL fit ordinal MDS to Ekman's similarity data for fourteen colours.

#### Scenario: Reading the chapter
- **WHEN** a reader opens the Non-metric multidimensional scaling chapter
- **THEN** the monotone constraint is shown as a numbered equation
- **AND** the fit is shown as a figure in which the fourteen colours lie on a circle in order of wavelength, followed by a Shepard diagram with a stepped monotone fit

### Requirement: Mathematical notation
The samples SHALL show how Quarto typesets mathematics: inline maths, numbered display equations, a multi-line aligned derivation, a matrix and a piecewise definition, as well as numbered definition and theorem blocks with a proof. Equation, definition and theorem numbers SHALL start with the chapter number.

#### Scenario: Reading an equation
- **WHEN** a reader views a numbered equation
- **THEN** it is typeset as mathematics rather than raw TeX, with its number, such as (2.1), at the right

#### Scenario: Reading a theorem
- **WHEN** a reader views the theorem in the Principal coordinates analysis chapter
- **THEN** it opens with a bold label such as "Theorem 2.1" followed by its name, and its proof follows it as a separate block

## MODIFIED Requirements

### Requirement: Python chapter
The book SHALL include an Applied MDS in Python chapter that runs classical MDS step by step, runs metric MDS with an existing implementation and draws the resulting map, all executed with Python and without R. The chapter SHALL refer back to the equations of the Principal coordinates analysis chapter. The distance data it uses SHALL ship with the template.

#### Scenario: Reading the chapter
- **WHEN** a reader opens the Applied MDS in Python chapter
- **THEN** a table of road distances, the classical and metric MDS configurations and a map drawn by Python are shown

#### Scenario: Matching the R results
- **WHEN** a reader compares the classical MDS coordinates printed in the Python chapter with those printed in the Principal coordinates analysis chapter
- **THEN** they agree to the printed precision

#### Scenario: Data ships with the template
- **WHEN** an adopter clones the repository with no network access
- **THEN** the Applied MDS in Python chapter still has its distance data locally

#### Scenario: Removing the chapter
- **WHEN** an adopter who does not use Python deletes the chapter file, its entry in the chapter list and its bullet in the Preface
- **THEN** the book renders without errors or warnings and Python is no longer needed

### Requirement: Cross-references
The samples SHALL include at least one cross-reference each to a figure, an equation, a section, a definition and a theorem, including at least one that links to another chapter, and each SHALL render as a numbered link to its target.

#### Scenario: Following a figure reference
- **WHEN** a reader clicks a figure reference such as "Figure 2.1"
- **THEN** the browser scrolls to that figure, and the figure shows the same number in its caption

#### Scenario: Following a reference to another chapter
- **WHEN** a reader clicks a reference in the Applied MDS in Python chapter to an equation in the Principal coordinates analysis chapter
- **THEN** that chapter opens at the equation, which shows the same number as the link

#### Scenario: No unresolved references
- **WHEN** the book is rendered
- **THEN** no page shows an unresolved reference marker such as `?@fig-`, `?@eq-` or `?@thm-`

### Requirement: Citations and references
The samples SHALL cite real published works for the methods they present, among them classical scaling, principal coordinates, non-metric MDS and the SMACOF algorithm. They SHALL also cite the sources of the data sets they use and `ggplot2`. Each citation SHALL link to its entry on the References page.

#### Scenario: Following a citation
- **WHEN** a reader clicks a citation in the Metric multidimensional scaling chapter
- **THEN** the full reference is shown, and the References page lists every cited work

## REMOVED Requirements

### Requirement: Introduction to R chapter
**Reason**: Replaced by the MDS chapters, which show R code and its output alongside mathematics and plots.
**Migration**: The MDS chapters show the same features: figures and code followed by its output. An adopter who wants an R primer can copy the chapter from the repository history before this change.

### Requirement: Descriptive Statistics chapter
**Reason**: Replaced by the MDS chapters, whose figures all use ggplot2.
**Migration**: ggplot2 examples now appear in every R chapter. The chapter remains in the repository history before this change.

### Requirement: Linear Regression chapter
**Reason**: Replaced by the MDS chapters, which have more equations to show. The Boston housing data it used is removed with it.
**Migration**: Equation, section and citation examples now appear in the MDS chapters. The chapter and its data remain in the repository history before this change.
