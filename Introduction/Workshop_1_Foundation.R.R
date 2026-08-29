#------------------------------------#
# MB5370: Techniques in Marine Science 1
# Programming Fundamentals - Worked Exercises
# Covers Workshops 1-4 tasks/exercises from the workbook
#------------------------------------#



# ============================================================
# WORKSHOP 1 - FOUNDATIONS
# ============================================================

# --- 1.4 Functions and arguments ---------------------------------
years_old <- 25.7
round(years_old)   # rounds up/down to nearest whole number (fixed typo: years-old -> years_old)
floor(years_old)   # rounds down

years_old <- 25.765
round(years_old, 2)  # 25.76, rounding to 2 decimal places (fixed typo: round -> correct spelling, years_olld -> years_old)

?round
args(round)

# --- 1.5 Packages: install & load tidyverse -----------------------
# Run install.packages() in the CONSOLE, not in a script, so it isn't re-run every time
# install.packages("tidyverse")
library(tidyverse)
library(dplyr)
library(ggplot2)

# --- 1.6 Data Types: Exercise - Checking Structures ---------------
site_name <- "Heron_Island"
transect_depth_m <- 12.5
bleaching_present <- TRUE
# Check using function class()
class(site_name)
class(transect_depth_m)
class(bleaching_present)

# Check using function str()
str(site_name)
str(transect_depth_m)
str(bleaching_present)


# --- 1.6 Exercise: rounding numbers (fix spelling discrepancy) ---
years_old <- 25.765
round(years_old, 2)   # fixed: years_olld -> years_old

# --- 1.6 Manipulating outputs: match field report to 1 decimal place ---
years_old <- 25.765
rounded_age <- round(years_old, 1)   # changed digits from 2 -> 1
paste("Average colony age is", rounded_age, "years old")

# --- 1.7 Data structures: Vectors -----------------------------------
fish_lengths <- c(124, 152, 98, 221, 146)
class(fish_lengths)     # fixed typo: fish_lenths -> fish_lengths

coral_spp <- c("Porites", "Acropora", "Montastrea")
class(coral_spp)

# Mixed-type vector - everything gets coerced to one type (character here)
notes_vec <- c("Acropora", 27.5, TRUE)
class(notes_vec)

# --- 1.7 Lists ---------------------------------------------------
notes <- list("Acropora", 27.5, TRUE)
notes
notes[[1]]

# --- 1.7 Data frames and tibbles ----------------------------------
my_dataframe <- data.frame(
  no = c(1, 2, 3),
  species = c("Plectropomus", "Scarus", "Pomacentrus"),
  present = c(TRUE, FALSE, TRUE)
)   # fixed: missing column names + mismatched parentheses
my_dataframe
str(my_dataframe)   # fixed typo: my_data_frame -> my_dataframe

my_dataframe$no <- as.factor(my_dataframe$no)
str(my_dataframe)

# --- 1.4 Debugging exercise: field survey data ---------------------
quadrat_area_m2 <- 0.25
number_of_quadrats <- 16
total_area_surveyed <- quadrat_area_m2 * number_of_quadrats

print(total_area_surveyed)   # fixed typo: total_area_surveyd -> total_area_surveyed
