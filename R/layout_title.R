# function takes a named list of character vectors and outputs the
# title row
#   - The character vector data is assumed to be fixed width, and that total width covers the column title
#   - this should also include some title padding that needs to be configurable
layout_title <- function(colour_cols, padding = layout_padding()) {

  col_names <- names(colour_cols)
  middle <- paste0(
    col_names,
    collapse = column_middle()
  )
  top_line <- paste0(
    column_end_left(),
    middle,
    column_end_right()
  )
  underline <-
    rep(
      header_divider(),
      nchar(top_line)
    ) |>
    paste0(collapse = "")

  title_section <-
    paste0(
      top_line,
      "\n",
      underline,
      "\n"
    )

  title_section
}
