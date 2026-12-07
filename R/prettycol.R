prettycol <- function(df, random_pal=random_palette(), n_col=6){

  # make colours repeat if more columns than colours:
  palette <- rep(random_pal, length.out = ncol(df))

  # convert to text
  res <- lapply(df, format)

  # pad and colour the values:
  colname_lengths <- nchar(colnames(df))

  res <- Map(function(col, colour, col_width, col_name) {
    col <- c(col_name, col)
    padded_col <- format(col, width = col_width)
    colour_fun <- crayon::make_style(colour)
    res <- colour_fun(padded_col)
    list(
      column_name = res[1],
      column_data = res[-1]
    )
  }, res, palette, colname_lengths, colnames(df))

  return(res)
}


