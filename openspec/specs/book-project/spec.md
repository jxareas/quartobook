# book-project Specification

## Purpose
Defines how the QuartoBook template is configured, which chapters it contains, how it renders and previews, and how execution results are stored so the book can be rebuilt reliably.

## Requirements

### Requirement: Book renders to a multi-page HTML site
The project SHALL render, from the repository root, to an HTML book with one page for the preface, one page per chapter and one page for the references. Rendered output SHALL be written to `_book/`.

#### Scenario: Full render succeeds
- **WHEN** a user with the documented prerequisites runs `quarto render` at the repository root
- **THEN** the command finishes without errors
- **AND** `_book/index.html` exists along with one HTML page per chapter and a references page

#### Scenario: Render reports no warnings about broken references
- **WHEN** the book is rendered
- **THEN** the render output contains no warnings about unresolved cross-references or missing citations

### Requirement: Chapters appear in a fixed order
The book SHALL present its pages in this order: an unnumbered Preface, then the numbered chapters Introduction to R, Descriptive Statistics, Linear Regression and Python with Jupyter, then an unnumbered References page.

#### Scenario: Sidebar order
- **WHEN** a reader opens the rendered book
- **THEN** the sidebar lists Preface, 1 Introduction to R, 2 Descriptive Statistics, 3 Linear Regression, 4 Python with Jupyter and References, in that order

#### Scenario: Page navigation
- **WHEN** a reader is on a chapter page
- **THEN** the page offers links to the previous and next pages in the same order

### Requirement: Local preview reloads on change
The project SHALL support a local preview that serves the book and refreshes the browser when a source file changes.

#### Scenario: Editing a chapter during preview
- **WHEN** a user runs `quarto preview` and then saves a change to a chapter file
- **THEN** the browser shows the updated chapter without the user restarting the preview

### Requirement: Each chapter renders on its own
Every chapter SHALL render correctly in its own session. No chapter SHALL rely on packages, options or objects created by another chapter. R chapters SHALL get their packages and shared options from one shared setup file that each of them loads.

#### Scenario: Rendering a single chapter
- **WHEN** a user renders only `02-descriptive-statistics.qmd`
- **THEN** the chapter renders without errors and its plots appear

#### Scenario: Changing shared setup
- **WHEN** a package is added to the shared setup file
- **THEN** that package is available in every R chapter without editing the chapters

### Requirement: Execution results are stored and reused
The project SHALL store the results of executed code in a committed folder and SHALL re-execute a chapter only when that chapter's source changes.

#### Scenario: Re-render with no source changes
- **WHEN** the book has been rendered once and the user renders it again without changing any chapter
- **THEN** no chapter code is executed and the output matches the previous render

#### Scenario: Rendering without the computing environment
- **WHEN** the book is rendered on a machine that has Quarto but not R or Python, with the stored results present and no chapter changed
- **THEN** the render succeeds using the stored results

#### Scenario: One chapter changes
- **WHEN** the user edits only one chapter and renders the book
- **THEN** only that chapter's code is executed again

### Requirement: Random examples are reproducible
Examples that draw random numbers SHALL produce the same output on every execution.

#### Scenario: Re-executing a random example
- **WHEN** the Introduction to R chapter is executed twice from a clean state
- **THEN** its random scatter plot and printed values are identical both times

### Requirement: Pages link back to the source repository
Every page SHALL show links to edit the page and to view its source in the `jxareas/quartobook` GitHub repository on the `master` branch.

#### Scenario: Edit link on a chapter
- **WHEN** a reader clicks the edit link on the Linear Regression page
- **THEN** the browser opens GitHub's editor for `03-linear-regression.qmd` on the `master` branch

### Requirement: External links open in a new tab
Every link to another site SHALL open in a new tab, including "Edit this page", "View source", "View book source" and the sidebar GitHub icon. Links between pages of the book SHALL open in the same tab.

#### Scenario: Viewing the source
- **WHEN** a reader clicks "View book source" or "Edit this page" on any page
- **THEN** GitHub opens in a new tab and the book stays open in the current one

#### Scenario: Following a cross-reference
- **WHEN** a reader clicks the link to Section 3.2 in the Python chapter
- **THEN** the Linear Regression page opens in the same tab

### Requirement: Book is searchable
The rendered book SHALL include full-text search across all pages.

#### Scenario: Searching for a term
- **WHEN** a reader searches for "regression"
- **THEN** the results include the Linear Regression chapter
