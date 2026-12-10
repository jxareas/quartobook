# Shared setup for every R chapter.
#
# Quarto renders each chapter in its own R session, so each R chapter loads
# this file in a hidden chunk at the top. Add the packages and options your
# book needs here instead of repeating them in every chapter.

# smacof attaches e1071, which masks ggplot2::element(), so load it first and
# let ggplot2 attach on top.
library(smacof)
library(ggplot2)
library(ggrepel)

# A fixed seed at the start of every chapter keeps random examples identical
# on every render, whatever order the chapters run in.
set.seed(1234)

# ragg draws figures with fonts registered through systemfonts, so figures
# can use the book's typeface from the copy in fonts/ without installing it.
knitr::opts_chunk$set(
  comment = "#>",
  fig.align = "center",
  dev = "ragg_png"
)

# Registered under its own name, because systemfonts refuses a name that an
# installed font already has, and so that every machine draws with these files.
book_font <- "QuartoBook Serif"
systemfonts::register_font(
  book_font,
  plain = "fonts/CormorantGaramond-Medium.ttf",
  bold = "fonts/CormorantGaramond-Bold.ttf"
)

# Every figure uses ggplot2's classic theme in the colours and typeface of the
# page. These repeat $book-ink and $book-muted from custom.scss, so change both
# files together. `ink` also sets the default colour of points, lines and text,
# but not of ggrepel labels, which get it separately. The theme font covers
# titles and axes only, so text drawn in the plot gets it as a default too.
book_ink <- "#1a1a1a"
book_muted <- "#6b6b6b"
theme_set(theme_classic(base_size = 14, base_family = book_font, ink = book_ink))
update_geom_defaults(GeomText, aes(family = book_font))
update_geom_defaults(GeomTextRepel, aes(colour = book_ink, family = book_font))

# Three muted colours for telling up to three groups apart: brick, coffee brown
# and ochre, the inks of an old printed plate. Each has at least 3:1 contrast
# on white. Brick and coffee look alike to readers with red-green colour
# blindness, so give them to groups that sit apart, and give every group a
# second cue too, such as shape, so the figure also reads in print.
book_groups <- c(brick = "#a43b38", coffee = "#6f4e37", ochre = "#ac8b26")
