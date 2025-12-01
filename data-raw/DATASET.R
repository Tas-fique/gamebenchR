# Load the raw CSV into an R object
game_benchmarks <- read.csv("data-raw/game_benchmarks.csv" )

# Save it into the package's data/ folder
usethis::use_data(game_benchmarks, overwrite = TRUE)

usethis::use_r("game_benchmarks")
