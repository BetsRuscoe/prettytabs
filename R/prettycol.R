

prettycol <- function(df){

  # colour palette (to be replaced with a function that fetches a brewer palette or someth)
  palette <- list(
    crayon::red,
    crayon::green,
    crayon::blue,
    crayon::yellow,
    crayon::magenta,
    crayon::cyan
  )

  # make colours repeat if more columns than colours:
  palette <- rep(palette, length.out = ncol(df))

  # convert to text
  res <- lapply(df, as.character)

  # then apply colours to cols:
  res <- Map(function(col, colour) {
    colour(col)
  }, res, palette)

  return(res)
}

prettycol(df=penguins)



function(){

  # generate a random pallete:
  n <- 5
  random_hex <- rgb(runif(n), runif(n), runif(n))
  print(random_hex)
  ###


  penguins_text <-
    penguins |>
    lapply(FUN = format)

  penguins_text["species"] <- lapply(penguins_text["species"], crayon::red)
  penguins_text["island"] <- lapply(penguins_text["island"], crayon::green)

  lapply(penguins_text, cat)

}
