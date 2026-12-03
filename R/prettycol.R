prettycol <- function(df, random_palette=random_palette(), n_col=6){

  # make colours repeat if more columns than colours:
  palette <- rep(random_palette, length.out = ncol(df))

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

  # testing::::::::::::::::::::::::::::::::::::

  test_colours <- function(){
    paste0(unlist(prettycol(penguins[1:20,])), collapse = " ") %>% cat()
  }

  # colour blind friendly stuff::::::::::::::::

  # colourblind-friendly palettes displayed
  display.brewer.all(colorblindFriendly = TRUE)
  # colourblind-friendly palettes
  cb_info <- subset(brewer.pal.info, colorblind == TRUE)
  # all hex codes for all palettes (at max available colours per palette)
  cb_hex_list <- mapply(
    brewer.pal,
    n = cb_info$maxcolors,
    name = rownames(cb_info)
  )
  random_palette <- sample(cb_hex_list, 1)[[1]]

  # Miles' fave colour (to be included in a palette: #15c25a) and number is 2
  # Bets' fave colour (to be included in a palette: #8579c7)

  # generate a random pallete:
  #palette <- rgb(runif(n_col), runif(n_col), runif(n_col))


  hcl_palettes(type = "qualitative", n = 6)
  #> HCL palettes
  #>
  #> Type:  Qualitative
  #> Names: Pastel 1, Dark 2, Dark 3, Set 2, Set 3, Warm, Cold, Harmonic, Dynamic

  # to get them out:
  colorspace::qualitative_hcl(
    n = 6,
    palette = "Pastel 1"
  )
  #> [1] "#FFC5D0" "#EAD1AB" "#BBDEB1" "#99E2D8" "#B8D8F8" "#EDC8F5"

}
