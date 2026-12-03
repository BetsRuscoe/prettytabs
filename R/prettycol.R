prettycol <- function(df, n_col=6){

  # generate a random pallete:
  palette <- rgb(runif(n_col), runif(n_col), runif(n_col))

  # make colours repeat if more columns than colours:
  palette <- rep(palette, length.out = ncol(df))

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



function(){

  # colour palette (to be replaced with a function that fetches a brewer palette or someth)
  palette <- list(
    crayon::red,
    crayon::green,
    crayon::blue,
    crayon::yellow,
    crayon::magenta,
    crayon::cyan
  )


  penguins_text <-
    penguins |>
    lapply(FUN = format)

  penguins_text["species"] <- lapply(penguins_text["species"], crayon::red)
  penguins_text["island"] <- lapply(penguins_text["island"], crayon::green)

  lapply(penguins_text, cat)

  # testing:

  test_colours <- function(){
    paste0(unlist(prettycol(penguins[1:20,])), collapse = " ") %>% cat()
  }

}
