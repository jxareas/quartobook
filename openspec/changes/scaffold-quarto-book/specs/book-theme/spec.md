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
Code blocks SHALL be visually distinct from body text and SHALL offer a button that copies the code.

#### Scenario: Copying code
- **WHEN** a reader clicks the copy button on a code block
- **THEN** the code, without its output, is placed on the clipboard

### Requirement: Branding lives in one place
All colour and font choices SHALL be defined in a single theme file, separate from the book's content and main configuration.

#### Scenario: Changing the primary colour
- **WHEN** an adopter changes the primary colour in the theme file and re-renders
- **THEN** every page uses the new colour, with no change to any chapter or to the main configuration file
