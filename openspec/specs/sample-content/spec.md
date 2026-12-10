# sample-content Specification

## Purpose
Defines the sample chapters that ship with QuartoBook, which show an adopter how R chapters, Python chapters and Quarto's authoring features look in a finished book.

## Requirements

### Requirement: Preface
The book SHALL open with an unnumbered Preface that says what QuartoBook is, that it is a template for R and Python books, and that the sample chapters are meant to be replaced.

#### Scenario: Opening the book
- **WHEN** a reader opens the book's home page
- **THEN** the Preface is shown and explains the purpose of the template

### Requirement: Introduction to R chapter
The book SHALL include an Introduction to R chapter covering installing R, using the console, simple arithmetic, vectors and a base-graphics scatter plot, with every code result shown below its code.

#### Scenario: Reading the chapter
- **WHEN** a reader opens the Introduction to R chapter
- **THEN** each code block is followed by its output, and the chapter ends with a scatter plot of random data

### Requirement: Descriptive Statistics chapter
The book SHALL include a Descriptive Statistics chapter that summarises the built-in `iris` dataset and shows a bar chart, a histogram, a density plot, a scatter plot, a jitter plot and a scatter plot with a regression line.

#### Scenario: Reading the chapter
- **WHEN** a reader opens the Descriptive Statistics chapter
- **THEN** the dataset preview, structure and summary are printed, and all six plots are shown

### Requirement: Linear Regression chapter
The book SHALL include a Linear Regression chapter that defines the linear model, fits simple, polynomial and multiple regression models to the Boston housing dataset shipped with the template, plots the simple and polynomial fits and explains the formula shorthand used for multiple regression.

#### Scenario: Reading the chapter
- **WHEN** a reader opens the Linear Regression chapter
- **THEN** the model summaries are printed and both fitted-line plots are shown

#### Scenario: Dataset ships with the template
- **WHEN** an adopter clones the repository with no network access
- **THEN** the Linear Regression chapter still has its dataset available locally

### Requirement: Python chapter
The book SHALL include a Python with Jupyter chapter that loads the same Boston dataset, prints a summary and shows at least one plot, all executed with Python and without R.

#### Scenario: Reading the chapter
- **WHEN** a reader opens the Python with Jupyter chapter
- **THEN** the dataset summary and the plot produced by Python are shown

#### Scenario: Removing the chapter
- **WHEN** an adopter who does not use Python deletes the chapter file, its entry in the chapter list and its bullet in the Preface
- **THEN** the book renders without errors or warnings and Python is no longer needed

### Requirement: Cross-references
The samples SHALL include at least one cross-reference each to a figure, an equation and a section, and each SHALL render as a numbered link to its target.

#### Scenario: Following a figure reference
- **WHEN** a reader clicks a figure reference such as "Figure 2.1"
- **THEN** the browser scrolls to that figure, and the figure shows the same number in its caption

#### Scenario: No unresolved references
- **WHEN** the book is rendered
- **THEN** no page shows an unresolved reference marker such as `?@fig-`

### Requirement: Citations and references
The samples SHALL cite real published works for the Grammar of Graphics, `ggplot2`, the Boston housing data and the Wilkinson-Rogers notation. Each citation SHALL link to its entry on the References page.

#### Scenario: Following a citation
- **WHEN** a reader clicks a citation in the Linear Regression chapter
- **THEN** the full reference is shown, and the References page lists every cited work

### Requirement: Callouts
The samples SHALL include at least one callout block, such as a note or tip, to show how asides look.

#### Scenario: Viewing a callout
- **WHEN** a reader reaches a callout in a sample chapter
- **THEN** it is displayed as a visually distinct box with a title
