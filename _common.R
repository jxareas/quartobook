# Shared setup for every R chapter.
#
# Quarto renders each chapter in its own R session, so each R chapter loads
# this file in a hidden chunk at the top. Add the packages and options your
# book needs here instead of repeating them in every chapter.

library(ggplot2)

# A fixed seed at the start of every chapter keeps random examples identical
# on every render, whatever order the chapters run in.
set.seed(1234)

knitr::opts_chunk$set(
  comment = "#>",
  fig.align = "center"
)
