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

  data_block <-
    Map(
      \(row) {
        row_middle <- paste0(row, collapse = column_middle())
        paste0(column_end_left(), row_middle, column_end_right())
      },
      purrr::transpose(colour_cols)
    ) |>
    unlist() |>
    paste0(collapse = "\n")


}
