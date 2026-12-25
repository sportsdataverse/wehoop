test_that("every column listed in the help has a description", {
  man <- test_path("..", "..", "man")
  skip_if_not(dir.exists(man), "help sources are not available")
  rd <- list.files(man, pattern = "\\.Rd$", full.names = TRUE)
  expect_gt(length(rd), 500)

  blank <- unlist(lapply(rd, function(path) {
    rows <- grep("\\\\cr\\s*$", readLines(path, encoding = "UTF-8"), value = TRUE)
    cells <- strsplit(sub("\\s*\\\\cr\\s*$", " ", rows), "\\tab", fixed = TRUE)
    empty <- vapply(cells, function(x) length(x) == 3 && !nzchar(trimws(x[[3]])), logical(1))
    vapply(cells[empty], function(x) paste0(basename(path), ": ", trimws(x[[1]])), character(1))
  }))
  expect_identical(as.character(blank), character())
})
