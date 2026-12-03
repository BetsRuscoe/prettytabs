prettytab <- function(tab) {
  coloured_tab <-
    prettycol(tab)

  layout_tab <-
    layout(
      coloured_tab
    )

  paste0(
    layout_tab,
    "\n"
  ) |>
  cat()

}

function() {
  tab <- head(penguins)
  prettytab(head(flights))
}
