



function(){penguins_text <-
  penguins |>
  lapply(FUN = format)

penguins_text["species"] <- lapply(penguins_text["species"], crayon::red)
penguins_text["island"] <- lapply(penguins_text["island"], crayon::green)

lapply(penguins_text, cat)

}
