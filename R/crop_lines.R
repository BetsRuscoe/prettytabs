# from github.com/milesmcbain/paint
# With MIT license
crop_lines <- function(lines, max_width = getOption("prettytabs.table_width", cli::console_width())) {
  long_lines <- crayon::col_nchar(lines) > max_width
  lines[long_lines] <- paste0(
    crayon::col_substring(lines[long_lines], 1, max_width - 1),
    crayon::bold("~")
  )
  lines
}
