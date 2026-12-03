# this function
#   - assumes a named list of character vectors - already coloured data
#   - is responsible for laying out the data in the pretty table form
#   - has a row limit - configurable
#   - has configurable dividers e.g. single live vs double line
#   - has a configurable total width
#   - uses options
#    - prettytabs.header_divider
#    - prettytabs.col_divider
layout <- function(colour_cols) {
  # should probably render this to some kind of fake buffer for interactive?
  title <- layout_title(colour_cols)
  cols <- layout_cols(colour_cols)

  table <-
    paste0(
      title,
      cols,
      collapse = "\n"
    )

  table
}

function() {

  name_widths <-
    names(penguins)

  colour_cols <-
    lapply(penguins, format)

  cat()

  penguins |>
    colnames() |>
    nchar()


}
