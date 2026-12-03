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



# function(){
#
#   hcl_palettes(type = "qualitative")
# #> HCL palettes
# #>
# #> Type:  Qualitative
# #> Names: Pastel 1, Dark 2, Dark 3, Set 2, Set 3, Warm, Cold, Harmonic, Dynamic
#
# # to get them out:
# colorspace::qualitative_hcl(
#   n = 6,
#   palette = "Pastel 1"
# )
# #> [1] "#FFC5D0" "#EAD1AB" "#BBDEB1" "#99E2D8" "#B8D8F8" "#EDC8F5"
# }
