# book-theme Specification

## Purpose
Defines the visual identity of the rendered book and keeps that branding in one place that an adopter can change.

## Requirements

### Requirement: Colour palette
The book SHALL use an editorial palette: near-black `#1a1a1a` ink on a white page, with greys for secondary text, hairlines and code backgrounds, and no accent colour. Ink SHALL also mark the structure of each page: a rule under the page title, a bar on the left of code blocks and the footer band. Hairlines, including the rule above each level 2 heading, SHALL be a very light grey. Links in the text SHALL be shown in the ink colour with a light underline.

#### Scenario: Link colour
- **WHEN** a reader views any page
- **THEN** body links are shown in `#1a1a1a` with an underline, and no purple or other accent colour appears in the page chrome

### Requirement: Typefaces
The book SHALL use Cormorant Garamond for body text, headings and the interface, and DM Mono for code. Numbers SHALL use lining numerals, and table columns SHALL use numerals of equal width. When a web font cannot be loaded, the text SHALL fall back to a system font of the same kind and remain readable.

#### Scenario: Fonts load
- **WHEN** a reader with internet access opens a page
- **THEN** body text, headings and sidebars render in Cormorant Garamond and code in DM Mono

#### Scenario: Fonts unavailable
- **WHEN** a reader opens a page without access to the font service
- **THEN** body text and headings render in a serif system font and code in a monospace system font

#### Scenario: Reading numbers
- **WHEN** a reader views the `boston.head()` table in the Python chapter
- **THEN** every digit sits on the baseline at full height and the digits line up in columns

### Requirement: Readable code blocks
Code blocks SHALL be visually distinct from body text, SHALL have an ink bar on their left edge and SHALL offer a button that copies the code. Printed code output SHALL be shown in a grey box without the bar. Code and output boxes SHALL share the left edge of the text column.

#### Scenario: Copying code
- **WHEN** a reader clicks the copy button on a code block
- **THEN** the code, without its output, is placed on the clipboard

#### Scenario: Reading printed output
- **WHEN** a reader views the output of `head(df)` in the Descriptive Statistics chapter
- **THEN** the output sits in a grey box with the same left edge as the code block above it, and only the code block has an ink bar

### Requirement: Headings
Headings SHALL use a semibold weight. Chapter and section numbers SHALL be shown in a muted grey. Each page title SHALL be followed by a solid ink rule, and each level 2 heading SHALL have a very light grey hairline above it in place of Quarto's grey rule below it.

#### Scenario: Reading a chapter title
- **WHEN** a reader opens a chapter
- **THEN** the chapter number is grey, the title is in semibold Cormorant Garamond with an ink rule beneath it, and each section heading has a very light grey hairline above it

### Requirement: Left sidebar layout
On screens at least 992 pixels wide, the left sidebar SHALL show, from top to bottom: the book title, a search box with a "Search" placeholder, a "Table of contents" label in spaced capitals, the chapter list and a grey "View book source" link below a divider, and SHALL be separated from the text by a hairline. Chapter links SHALL use the ink colour with grey chapter numbers, and the current chapter SHALL be bold.

#### Scenario: Desktop sidebar
- **WHEN** a reader opens the Descriptive Statistics chapter on a desktop screen
- **THEN** the sidebar shows the title, search box, "Table of contents" label, chapter list and "View book source" link in that order, with "2 Descriptive Statistics" in bold

#### Scenario: Narrow screen
- **WHEN** a reader opens the same page on a screen narrower than 992 pixels
- **THEN** the sidebar collapses into a menu button and the text fits the screen without horizontal scrolling

### Requirement: Right sidebar
The right sidebar SHALL be titled "On this page" in spaced capitals, show the current section in bold and show grey "Edit this page" and "View source" links below a divider.

#### Scenario: Scrolling a chapter
- **WHEN** a reader scrolls to the Plots section of the Descriptive Statistics chapter
- **THEN** the "Plots" entry in the right sidebar is shown in bold

### Requirement: Page navigation and footer
Previous and next chapter links SHALL be shown at the bottom of each page as plain underlined links. Every page SHALL end with an ink footer band in white text that credits the author on the left and Quarto on the right.

#### Scenario: Reaching the end of a chapter
- **WHEN** a reader scrolls to the bottom of the Descriptive Statistics chapter
- **THEN** they see underlined links to Introduction to R and Linear Regression, followed by a black footer reading "QuartoBook was written by Jonathan Areas." and "Built with Quarto."

### Requirement: Branding lives in one place
All colour, font and layout styling SHALL be defined in a single theme file, separate from the book's content and main configuration. Text that appears in the interface, such as the footer, sidebar labels and the search placeholder, SHALL be set in the main configuration file.

#### Scenario: Changing the ink colour
- **WHEN** an adopter changes the ink colour in the theme file and re-renders
- **THEN** text, headings and links on every page use the new colour, with no change to any chapter or to the main configuration file
