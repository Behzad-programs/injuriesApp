url <- "https://raw.githubusercontent.com/hadley/mastering-shiny/main/neiss/injuries.tsv.gz"
tmp <- tempfile(fileext = ".tsv.gz")

download.file(url, tmp, mode = "wb")

injuries <- vroom::vroom(tmp)

usethis::use_data(injuries, internal = TRUE, overwrite = TRUE)
