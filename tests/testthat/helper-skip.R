# Every test calls the live Datamuse API, whose results change over time.
# Skip on CRAN, and anywhere the API cannot be reached.
skip_if_no_api <- function() {
  testthat::skip_on_cran()
  testthat::skip_if_offline("api.datamuse.com")
}
