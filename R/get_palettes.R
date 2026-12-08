get_palettes <- function() {

  # fetch RColorBrewer palettes
  cb_info <- subset(RColorBrewer::brewer.pal.info,
                    colorblind == TRUE & category == "qual")
  brewer <- Map(RColorBrewer::brewer.pal,
                cb_info$maxcolors, rownames(cb_info))

  # fetch colorspace palettes
    hcl <- lapply(rownames(colorspace::hcl_palettes("qualitative")),
                function(p) colorspace::qualitative_hcl(6, palette = p))

  # fetch cli pelttes
  ansi <- lapply(seq_len(nrow(cli::ansi_palettes)),
                 function(i) unname(unlist(cli::ansi_palettes[i, 2:7])))

  palettes <- unique(c(brewer, hcl, ansi))

  # remove palettes with insufficient colour contrast:
  palettes <- palettes[-c(4,8,9,10,11)]

  return(palettes)
}
