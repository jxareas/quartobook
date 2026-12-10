## ADDED Requirements

### Requirement: Figure style
Figures SHALL have a classic look that matches the page: a white background and axis lines without grid lines, with marks and text in the ink colour and grey for secondary marks, and text set in Cormorant Garamond from font files kept in the repository. Figures made with R and with Python SHALL share this look. Figures that show an MDS configuration SHALL use the same scale on both axes, so that distances on the page are not stretched. Colour SHALL appear in a figure only when it carries information: when colour is what the data is about, as in the colour similarity example, where each point is drawn in the colour it stands for, or to tell up to three groups apart. Groups SHALL take their colours from one muted palette defined in the shared R setup, checked for colour-blind separation and contrast on white, and SHALL also differ in a second cue such as shape.

#### Scenario: Viewing a figure
- **WHEN** a reader views any figure other than the colour similarity figure and figures of groups
- **THEN** it has a white background, axis lines and no grid lines, and its marks and labels are ink or grey

#### Scenario: Telling groups apart
- **WHEN** a reader views the iris principal coordinates figure in the Principal coordinates analysis chapter
- **THEN** each species has its own colour from the shared palette and its own point shape, so the species can be told apart without colour

#### Scenario: Comparing R and Python figures
- **WHEN** a reader compares the map in the Applied MDS in Python chapter with the map in the Metric MDS chapter
- **THEN** both have a white background, ink axis lines, no grid lines and ink points with city labels

#### Scenario: Reading a map
- **WHEN** a reader views a figure of an MDS configuration
- **THEN** one unit on the horizontal axis spans the same length on the page as one unit on the vertical axis

#### Scenario: Colour as data
- **WHEN** a reader views the colour similarity figure in the Non-metric MDS chapter
- **THEN** each of the fourteen colours is drawn in an approximation of its own hue

## MODIFIED Requirements

### Requirement: Typefaces
The book SHALL use Cormorant Garamond for body text, headings and the interface, and Fira Code for code. Numbers SHALL use lining numerals, and table columns SHALL use numerals of equal width. When a web font cannot be loaded, the text SHALL fall back to a system font of the same kind and remain readable.

#### Scenario: Fonts load
- **WHEN** a reader with internet access opens a page
- **THEN** body text, headings and sidebars render in Cormorant Garamond and code in Fira Code

#### Scenario: Fonts unavailable
- **WHEN** a reader opens a page without access to the font service
- **THEN** body text and headings render in a serif system font and code in a monospace system font

#### Scenario: Reading numbers
- **WHEN** a reader views the table of road distances in the Applied MDS in Python chapter
- **THEN** every digit sits on the baseline at full height and the digits line up in columns

### Requirement: Readable code blocks
Code blocks SHALL be visually distinct from body text, SHALL have an ink bar on their left edge and SHALL offer a button that copies the code. Printed code output SHALL be shown in a grey box without the bar. Code and output boxes SHALL share the left edge of the text column.

#### Scenario: Copying code
- **WHEN** a reader clicks the copy button on a code block
- **THEN** the code, without its output, is placed on the clipboard

#### Scenario: Reading printed output
- **WHEN** a reader views the printed eigenvalues in the Principal coordinates analysis chapter
- **THEN** the output sits in a grey box with the same left edge as the code block above it, and only the code block has an ink bar

### Requirement: Left sidebar layout
On screens at least 992 pixels wide, the left sidebar SHALL show, from top to bottom: the book title, a search box with a "Search" placeholder, a "Table of contents" label in spaced capitals, the chapter list and a grey "View book source" link below a divider, and SHALL be separated from the text by a hairline. Chapter links SHALL use the ink colour with grey chapter numbers, and the current chapter SHALL be bold.

#### Scenario: Desktop sidebar
- **WHEN** a reader opens the Principal coordinates analysis chapter on a desktop screen
- **THEN** the sidebar shows the title, search box, "Table of contents" label, chapter list and "View book source" link in that order, with "2 Principal coordinates analysis" in bold

#### Scenario: Narrow screen
- **WHEN** a reader opens the same page on a screen narrower than 992 pixels
- **THEN** the sidebar collapses into a menu button and the text fits the screen without horizontal scrolling

### Requirement: Right sidebar
The right sidebar SHALL be titled "On this page" in spaced capitals, show the current section in bold and show grey "Edit this page" and "View source" links below a divider.

#### Scenario: Scrolling a chapter
- **WHEN** a reader scrolls to the section on road distances in Europe in the Principal coordinates analysis chapter
- **THEN** that section's entry in the right sidebar is shown in bold

### Requirement: Page navigation and footer
Previous and next chapter links SHALL be shown at the bottom of each page as plain underlined links. Every page SHALL end with an ink footer band in white text that credits the author on the left and Quarto on the right.

#### Scenario: Reaching the end of a chapter
- **WHEN** a reader scrolls to the bottom of the Principal coordinates analysis chapter
- **THEN** they see underlined links to Multidimensional scaling and Metric MDS, followed by a black footer reading "QuartoBook was written by Jonathan Areas as a template for Quarto books in R and Python. The chapters are samples." and "Built with Quarto."

### Requirement: Branding lives in one place
All colour, font and layout styling of the pages SHALL be defined in a single theme file, separate from the book's content and main configuration. The look of R figures SHALL be set once in the shared R setup file, not in each chapter. Text that appears in the interface, such as the footer, sidebar labels and the search placeholder, SHALL be set in the main configuration file.

#### Scenario: Changing the ink colour
- **WHEN** an adopter changes the ink colour in the theme file and re-renders
- **THEN** text, headings and links on every page use the new colour, with no change to any chapter or to the main configuration file

#### Scenario: Changing the figure style
- **WHEN** an adopter changes the figure theme in the shared R setup file and renders each R chapter on its own
- **THEN** every R figure uses the new style, with no change to any chapter
