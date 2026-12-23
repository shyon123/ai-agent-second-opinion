# Code the agent (gpt-oss via NRP, Cleaning mode) ran in run 3, in order, copied
# unchanged from conversation.json. One executeCode call with invalid input never
# ran and is left out. The last call runs clean_state_g24_sov_data.R, the script
# the agent wrote; it is in this folder.

# ---- Call 1: Load sample and show column names ----
library(readr)
# Read a sample of rows to inspect columns and types
sample_df <- read_csv('data/state_g24_sov_data_by_g24_srprec.csv', n_max = 1000)
# Show column names
colnames(sample_df)

# ---- Call 2: Check election types ----
# Examine unique values in ELECTION column
unique(sample_df$ELECTION)

# ---- Call 3: Column type and missingness summary ----
library(dplyr)
# Get a summary of each column: type and missing count
col_summary <- tibble(
  name = names(sample_df),
  type = sapply(sample_df, typeof),
  missing = sapply(sample_df, function(x) sum(is.na(x)))
)
print(head(col_summary, 20))

# ---- Call 4: Check US House district column ----
# Unique values for USPREP01 (maybe district?)
unique(sample_df$USPREP01)

# ---- Call 5: preview US House columns ----
sample_df |> select(USPREP01, USPDEM01, USPREP01, USPREP01) |> head()

# ---- Call 6: list US-prefixed columns ----
names(sample_df)[grep('US', names(sample_df))]

# ---- Call 7: USPREP01 value counts (sample) ----
library(dplyr)
# Count distinct values of USPREP01
us_dist <- sample_df %>% count(USPREP01, sort = TRUE)
print(head(us_dist, 15))

# ---- Call 8: USPDEM01 value counts ----
sample_df %>% count(USPDEM01, sort = TRUE) %>% head(15)

# ---- Call 9: duplicate SRPREC_KEY count ----
sample_df %>% count(SRPREC_KEY) %>% filter(n > 1) %>% nrow()

# ---- Call 10: Run cleaning script ----
source('clean_state_g24_sov_data.R')
