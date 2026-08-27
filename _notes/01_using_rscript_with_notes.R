############################################################
# Cookie Cats in an R Script
# Student look-back version
#
# This file is a script version of the main steps we worked through
# in class. It starts with the small Console example and then moves
# to the full Cookie Cats dataset.
############################################################

# ----------------------------------------------------------
# 1. Warm-up: a tiny dataset built by hand
# ----------------------------------------------------------

# In class, we began by typing a few simple vectors into the Console.
# The goal was just to get comfortable creating objects in R.
userid <- c(101, 102, 103)
version <- c("gate_30", "gate_40", "gate_30")
sum_gamerounds <- c(12, 30, 8)
retention_7 <- c(FALSE, TRUE, FALSE)

# We then combined those separate vectors into one small dataset.
mini_cats <- data.frame(
  userid = userid,
  version = version,
  sum_gamerounds = sum_gamerounds,
  retention_7 = retention_7
)

# These commands give us a quick feel for the dataset.
mini_cats
nrow(mini_cats)
ncol(mini_cats)
names(mini_cats)

# A simple calculation using one variable from the dataset.
mean(mini_cats$sum_gamerounds)

# ----------------------------------------------------------
# 2. Move from a tiny example to the full dataset
# ----------------------------------------------------------

# Load the package we need to read a csv file.
library(readr)

# Import the full Cookie Cats dataset.
cats <- read_csv("data/cookie_cats.csv")

# Start by inspecting its basic shape.
nrow(cats)
ncol(cats)
names(cats)
head(cats)

# Check whether any rows are duplicated.
sum(duplicated(cats))

# Check the kind of object we imported, and the type of one variable.
class(cats)
typeof(cats$retention_1)

# ----------------------------------------------------------
# 3. Create a new variable
# ----------------------------------------------------------

# This shows how we can add a new column to a dataset.
cats$sum_gamerounds_div10 <- cats$sum_gamerounds / 10

# ----------------------------------------------------------
# 4. Next step
# ----------------------------------------------------------

# At this point, the script is already useful because it keeps a
# record of the code we ran. But once we want more explanation,
# structure, and results in one place, Quarto becomes a better format.