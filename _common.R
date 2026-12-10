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

knitr::opts_chunk$set(
  comment = "#>",
  fig.align = "center"
)

# Every figure uses ggplot2's classic theme in the colours of the page. These
# repeat $book-ink and $book-muted from custom.scss, so change both files
# together. `ink` also sets the default colour of points, lines and text, but
# not of ggrepel labels, which get it separately.
book_ink <- "#1a1a1a"
book_muted <- "#6b6b6b"
theme_set(theme_classic(base_size = 12, ink = book_ink))
update_geom_defaults(GeomTextRepel, aes(colour = book_ink))
