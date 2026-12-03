# function takes a named list of character vectors and outputs the
# title row
#   - The character vector data is assumed to be fixed width, and that total width covers the column title
#   - this should also include some title padding that needs to be configurable
layout_title <- function(colour_cols, padding = layout_padding()) {

  col_names <-
    vapply(colour_cols, \(x) x$column_name, character(1))

  col_data <-
    lapply(colour_cols, \(x) x$column_data)

  col_name_widths <-
    vapply(
      col_data,
      \(x) nchar(crayon::strip_style(x[[1]])), # need to remove crayon colouring here to count chars otherwise special chars get counted and break alignment
      numeric(1)
    )
  padded_col_names <-
    Map(
      \(name, width) format(name, width = width),
      col_names,
      col_name_widths
    )

  middle <- paste0(
    padded_col_names,
    collapse = column_middle()
  )

  top_line <- paste0(
    column_end_left(),
    middle,
    column_end_right()
  ) |>
    crop_lines()

  underline <-
    rep(
      header_divider(),
      nchar(crayon::strip_style(top_line))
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
