#' .. content for \description{} (no empty lines) ..
#'
#' .. content for \details{} ..
#'
#' @title
#' @param colour_cols
#' @return
#' @author =
#' @export
layout_cols <- function(colour_cols) {

  col_data <-
    lapply(colour_cols, \(x) x$column_data)

  data_block <-
    Map(
      \(row) {
        row_middle <- paste0(row, collapse = column_middle())
        paste0(column_end_left(), row_middle, column_end_right())
      },
      purrr::transpose(col_data)
    ) |>
    unlist() |>
    crop_lines() |>
    paste0(collapse = "\n")

  data_block
}
