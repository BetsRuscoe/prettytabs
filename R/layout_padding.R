layout_padding <- function() {
  getOption("prettytabs.layout_padding", 1)
}

layout_pad <- function() {
  rep(" ", layout_padding())
}
