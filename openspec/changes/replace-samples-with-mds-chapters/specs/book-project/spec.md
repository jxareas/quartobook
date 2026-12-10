## MODIFIED Requirements

### Requirement: Chapters appear in a fixed order
The book SHALL present its pages in this order: an unnumbered Preface, then the numbered chapters Multidimensional scaling, Principal coordinates analysis, Metric multidimensional scaling, Non-metric multidimensional scaling and Applied MDS in Python, then an unnumbered References page.

#### Scenario: Sidebar order
- **WHEN** a reader opens the rendered book
- **THEN** the sidebar lists Preface, 1 Multidimensional scaling, 2 Principal coordinates analysis, 3 Metric multidimensional scaling, 4 Non-metric multidimensional scaling, 5 Applied MDS in Python and References, in that order

#### Scenario: Short label for the Principal coordinates analysis chapter
- **WHEN** a reader opens the Principal coordinates analysis chapter
- **THEN** its heading reads "2 Principal coordinates analysis (PCoA)", while the sidebar, the previous and next links on neighbouring pages and the page title bar on narrow screens read "2 Principal coordinates analysis"

#### Scenario: Page navigation
- **WHEN** a reader is on a chapter page
- **THEN** the page offers links to the previous and next pages in the same order

### Requirement: Each chapter renders on its own
Every chapter SHALL render correctly in its own session. No chapter SHALL rely on packages, options or objects created by another chapter. R chapters SHALL get their packages and shared options from one shared setup file that each of them loads.

#### Scenario: Rendering a single chapter
- **WHEN** a user renders only the Principal coordinates analysis chapter
- **THEN** the chapter renders without errors and its plots appear

#### Scenario: Changing shared setup
- **WHEN** a package is added to the shared setup file
- **THEN** that package is available in every R chapter without editing the chapters

### Requirement: Random examples are reproducible
Examples that draw random numbers SHALL produce the same output on every execution.

#### Scenario: Re-executing a random example
- **WHEN** the Applied MDS in Python chapter is executed twice from a clean state
- **THEN** its metric MDS configuration and stress are identical both times

#### Scenario: Re-executing a labelled map
- **WHEN** the Principal coordinates analysis chapter is executed twice from a clean state
- **THEN** the city labels on its map are in the same places both times

### Requirement: Pages link back to the source repository
Every page SHALL show links to edit the page and to view its source in the `jxareas/quartobook` GitHub repository on the `master` branch.

#### Scenario: Edit link on a chapter
- **WHEN** a reader clicks the edit link on the Metric multidimensional scaling page
- **THEN** the browser opens GitHub's editor for that chapter's source file on the `master` branch

### Requirement: External links open in a new tab
Every link to another site SHALL open in a new tab, including "Edit this page", "View source", "View book source" and the sidebar GitHub icon. Links between pages of the book SHALL open in the same tab.

#### Scenario: Viewing the source
- **WHEN** a reader clicks "View book source" or "Edit this page" on any page
- **THEN** GitHub opens in a new tab and the book stays open in the current one

#### Scenario: Following a cross-reference
- **WHEN** a reader clicks a link in the Applied MDS in Python chapter to an equation in the Principal coordinates analysis chapter
- **THEN** the Principal coordinates analysis page opens in the same tab

### Requirement: Book is searchable
The rendered book SHALL include full-text search across all pages.

#### Scenario: Searching for a term
- **WHEN** a reader searches for "stress"
- **THEN** the results include the Metric multidimensional scaling and Non-metric multidimensional scaling chapters
