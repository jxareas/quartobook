# template-repository Specification

## Purpose
Defines what someone who copies QuartoBook to start a new book receives: documentation, version-control hygiene and a small, clear set of files to edit.

## Requirements

### Requirement: README explains how to use the template
The README SHALL explain what QuartoBook is, list the prerequisites with the commands to install them, give the commands to preview and render the book, list the files to edit when starting a new book and describe the repository layout.

#### Scenario: New adopter sets up the book
- **WHEN** a person who has never seen the project follows the README on a machine with R, Python and Quarto installed
- **THEN** they can install the missing packages and preview the book without any other source of information

### Requirement: Book identity is set in one configuration file
The book's title, author and repository links SHALL be defined in the main configuration file and SHALL NOT be repeated in chapter files.

#### Scenario: Starting a new book
- **WHEN** an adopter changes the title, author and repository URL in the main configuration file and re-renders
- **THEN** every page shows the new title and author, and the edit and source links point to the new repository

### Requirement: Build output is kept out of version control
Rendered output and Quarto's temporary files SHALL be ignored by git. Stored execution results SHALL NOT be ignored, so they can be committed.

#### Scenario: Status after a render
- **WHEN** a user renders the book and runs `git status`
- **THEN** `_book/`, `.quarto/` and any intermediate notebook files are not listed
- **AND** new or changed files under `_freeze/` are listed

### Requirement: Consistent line endings
Text source files used by the book, including Quarto documents, YAML, SCSS, BibTeX and R files, SHALL be stored with LF line endings regardless of the contributor's operating system.

#### Scenario: Committing from Windows
- **WHEN** a contributor on Windows commits a new `.qmd` file
- **THEN** the file is stored in the repository with LF line endings

### Requirement: Stored results do not clutter reviews
Files under `_freeze/` SHALL be marked as generated so that GitHub collapses them in pull request diffs and leaves them out of language statistics.

#### Scenario: Reviewing a pull request
- **WHEN** a pull request changes a chapter and its stored results
- **THEN** GitHub shows the chapter diff expanded and the `_freeze/` changes collapsed as generated

### Requirement: RStudio project
The repository SHALL include an RStudio project file so that opening it in RStudio sets the working directory to the repository root.

#### Scenario: Opening in RStudio
- **WHEN** a user opens `quartobook.Rproj` in RStudio
- **THEN** the R working directory is the repository root and the book can be rendered from the IDE
