
cols <- c(
  "team_id",
  "team",
  "mascot",
  "display_name",
  "short_name",
  "abbreviation",
  "color",
  "alternate_color",
  "logo",
  "logo_dark"
)

test_that("ESPN - WNBA Teams", {
  skip_on_cran()
  skip_espn_test()
  x <- espn_wnba_teams()
  # zero rows is also what the function returns when it cannot read the answer: skip only when ESPN itself lists no team
  if (NROW(x) == 0) {
    url <- "http://site.api.espn.com/apis/site/v2/sports/basketball/wnba/teams?limit=1000"
    listed <- tryCatch(
      length(purrr::pluck(jsonlite::fromJSON(.resp_text(.retry_request(url)), simplifyVector = FALSE),
                          "sports", 1, "leagues", 1, "teams")),
      error = function(e) 0L
    )
    skip_if(listed == 0, "ESPN listed no teams at test time")
  }
  expect_in(cols, colnames(x))
  expect_s3_class(x, "data.frame")
})
 
