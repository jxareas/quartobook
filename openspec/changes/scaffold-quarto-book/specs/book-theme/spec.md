## Purpose

Defines the visual identity of the rendered book and keeps that branding in one place that an adopter can change.

## ADDED Requirements

### Requirement: Primary colour
The book SHALL use `#4E11A8` as its primary colour for links, the active sidebar item and other accent elements.

#### Scenario: Link colour
- **WHEN** a reader views any page
- **THEN** body links are shown in `#4E11A8`

### Requirement: Typefaces
The book SHALL use Lato for body text, Poppins for headings and DM Mono for code. When a web font cannot be loaded, the text SHALL fall back to a system font of the same kind and remain readable.

#### Scenario: Fonts load
- **WHEN** a reader with internet access opens a page
- **THEN** body text renders in Lato, headings in Poppins and code in DM Mono

#### Scenario: Fonts unavailable
- **WHEN** a reader opens a page without access to the font service
- **THEN** body text and headings render in a sans-serif system font and code in a monospace system font

### Requirement: Readable code blocks
Code blocks SHALL be visually distinct from body text and SHALL offer a button that copies the code. Printed code output SHALL be shown in the same kind of rounded grey box as the code that produced it.

#### Scenario: Copying code
- **WHEN** a reader clicks the copy button on a code block
- **THEN** the code, without its output, is placed on the clipboard

#### Scenario: Reading printed output
- **WHEN** a reader views the output of `head(df)` in the Descriptive Statistics chapter
- **THEN** the output sits in a rounded grey box matching the code block above it

### Requirement: Headings
Headings SHALL use a regular font weight. Chapter and section numbers SHALL be shown in a muted grey, and level 2 headings SHALL have no rule underneath.

#### Scenario: Reading a chapter title
- **WHEN** a reader opens a chapter
- **THEN** the chapter number is grey, the title is in regular-weight Poppins and no line is drawn under its section headings

### Requirement: Left sidebar layout
On screens at least 992 pixels wide, the left sidebar SHALL show, from top to bottom: the book title in the primary colour, a search box with a "Search" placeholder, a "Table of contents" label, the chapter list and a "View book source" link below a divider. Chapter links SHALL use the primary colour with grey chapter numbers, and the current chapter SHALL be bold.

#### Scenario: Desktop sidebar
- **WHEN** a reader opens the Descriptive Statistics chapter on a desktop screen
- **THEN** the sidebar shows the title, search box, "Table of contents" label, chapter list and "View book source" link in that order, with "2 Descriptive Statistics" in bold

#### Scenario: Narrow screen
- **WHEN** a reader opens the same page on a screen narrower than 992 pixels
- **THEN** the sidebar collapses into a menu button and the text fits the screen without horizontal scrolling

### Requirement: Right sidebar
The right sidebar SHALL be titled "On this page", highlight the current section and show "Edit this page" and "View source" links in the primary colour below a divider.

#### Scenario: Scrolling a chapter
- **WHEN** a reader scrolls to the Plots section of the Descriptive Statistics chapter
- **THEN** the "Plots" entry in the right sidebar is highlighted

### Requirement: Page navigation and footer
Previous and next chapter links SHALL be shown as raised cards at the bottom of each page. Every page SHALL end with a footer band in the primary colour that credits the author on the left and Quarto on the right.

#### Scenario: Reaching the end of a chapter
- **WHEN** a reader scrolls to the bottom of the Descriptive Statistics chapter
- **THEN** they see cards linking to Introduction to R and Linear Regression, followed by a purple footer reading "QuartoBook was written by Jon Areas." and "Built with Quarto."

### Requirement: Branding lives in one place
All colour, font and layout styling SHALL be defined in a single theme file, separate from the book's content and main configuration. Text that appears in the interface, such as the footer, sidebar labels and the search placeholder, SHALL be set in the main configuration file.

#### Scenario: Changing the primary colour
- **WHEN** an adopter changes the primary colour in the theme file and re-renders
- **THEN** every page uses the new colour, with no change to any chapter or to the main configuration file
