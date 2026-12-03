header_divider <- function() {
  getOption("prettytabs.header_divider", default = "-")
}

column_divider <- function() {
  getOption("prettytabs.row_divider", default = "|")
}

column_middle <- function() {
  paste0(
    layout_pad(),
    column_divider(),
    layout_pad()
  )
}

column_end_left <- function() {
  paste0(
    column_divider(),
    layout_pad()
  )
}

column_end_right <- function() {
  paste0(
    layout_pad(),
    column_divider()
  )
}
