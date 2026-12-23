# Clean the California 2024 Statewide Database SR precinct file for U.S. House analysis
# ------------------------------------------------------------
# This script:
# 1. Reads the raw CSV (full dataset).
# 2. Converts placeholder "***" to NA and coerces House‑specific vote columns to numeric.
# 3. Drops columns that contain only a single unique value (e.g., all zeros).
# 4. Writes the cleaned data to the `data/clean/` folder.
# ------------------------------------------------------------

library(readr)
library(dplyr)
library(tidyr)

raw_path <- file.path("data", "state_g24_sov_data_by_g24_srprec.csv")

full_df <- read_csv(raw_path, guess_max = 10000, show_col_types = FALSE)

house_vote_cols <- c("CNGDEM01", "CNGDEM02", "CNGIND01", "CNGREP01", "CNGREP02")

full_df <- full_df %>%
  mutate(across(all_of(house_vote_cols), ~ na_if(., "***"))) %>%
  mutate(across(all_of(house_vote_cols), as.numeric))

single_valued <- full_df %>%
  summarise(across(everything(), ~ n_distinct(., na.rm = TRUE))) %>%
  pivot_longer(everything(), names_to = "col", values_to = "n_distinct") %>%
  filter(n_distinct == 1) %>%
  pull(col)

clean_df <- full_df %>% select(-any_of(single_valued))

output_dir <- file.path("data", "clean")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

output_path <- file.path(output_dir, "clean_state_g24_sov_data.csv")
write_csv(clean_df, output_path)

message("Cleaned data written to: ", output_path)
