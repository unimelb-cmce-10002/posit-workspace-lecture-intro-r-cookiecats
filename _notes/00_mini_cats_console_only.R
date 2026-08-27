############################################################
# Console demo: creating a tiny Cookie Cats-style dataset
# This is a copy of what the instructor typed into the Console.
# The goal here was to get comfortable typing simple R objects
# before working with a full dataset.
############################################################

# Start with a few very small vectors so we can build the dataset ourselves
userid <- c(101, 102, 103)
version <- c("gate_30", "gate_40", "gate_30")
sum_gamerounds <- c(12, 30, 8)
retention_7 <- c(FALSE, TRUE, FALSE)

# Print each object to quickly check that it contains what we expect
userid
version
sum_gamerounds
retention_7

# Combine the separate vectors into one table-like dataset
mini_cats <- data.frame(
  userid = userid,
  version = version,
  sum_gamerounds = sum_gamerounds,
  retention_7 = retention_7
)

# Take a first look at the dataset's shape and variable names
mini_cats
nrow(mini_cats)
ncol(mini_cats)
names(mini_cats)

# Do one simple calculation using a single column from the dataset
mean(mini_cats$sum_gamerounds)