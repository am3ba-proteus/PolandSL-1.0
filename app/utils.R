# utils.R

match_function <- function(input, lookup_plsl) {

  # helper cleaning function
  clean_function <- function(x) {
      x |>
        str_remove_all("×") |> 
        str_remove_all(" x ") |> 
        str_remove_all(" X ") |> 
        str_remove("^[xX]\\s+") |> 
        str_remove_all('["“”]') |> 
        str_to_lower() |>
        str_replace_all(" sensu lato", " s.l.") |> 
        str_replace_all(" sensu stricto", " s.str.") |> 
        str_replace_all(" s.s.", " s.str.") |> 
        str_replace_all(" ssp.", "subsp.") |> 
        str_replace_all(" spec.", "sp.") |> 
        stri_trans_general("latin-ascii") |>
        str_remove_all("\\s+")
    }

  # ensure input is a data frame
  data <- data.frame(
    inputName = input,
    stringsAsFactors = FALSE
  )

  data <- filter(data, !is.na(inputName))

  # create a lookup column from input
  data$lookup <- clean_function(data$inputName)

  # find exact matches
  data_exact <- data |> 
    inner_join(
      y = lookup_plsl,
      by = "lookup"
    ) |> 
    mutate(
      character_difference = 0
    )
  
  # for the entries with no exact matches, perform fuzzy match
  data_fuzzy <- data |> 
    anti_join(
      y = lookup_plsl,
      by = "lookup"
    ) |> 
    stringdist_left_join(
      y = lookup_plsl,
      by = "lookup",
      max_dist = 2,
      method = "lv",
      distance_col = "character_difference"
    )

  result <- data_exact |> 
    bind_rows(data_fuzzy) |> 
    select(
      inputName, 
      matchedName = name,
      character_difference,
      PolandSL_taxonID
    ) |> 
    group_by(PolandSL_taxonID) |>
    filter(
      if (any(character_difference == 0, na.rm = TRUE)) {
        row_number() == which(character_difference == 0)[1]
      } else {
        TRUE
      }
    ) |> 
    ungroup()
  }