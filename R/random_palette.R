random_palette <- function(){

  # colourblind-friendly palettes
  cb_info <- subset(RColorBrewer::brewer.pal.info, colorblind == TRUE)
  # all hex codes for all palettes (at max available colours per palette)
  cb_hex_list <- mapply(
    RColorBrewer::brewer.pal,
    n = cb_info$maxcolors,
    name = rownames(cb_info)
  )
  random_palette <- sample(cb_hex_list, 1)[[1]]

  return(random_palette)
}
