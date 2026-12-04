## Resubmission

This release fixes the test failure shown on the CRAN check results page
(`test_rhymer.R:35`, a word no longer returned by the live Datamuse API).

* Tests that call the Datamuse API are now skipped on CRAN and when offline,
  and no longer assert API-ranked words that may change.
* `datamuse_api()` fails with an informative message when the API is unreachable.
* The vignette only evaluates code when the API is reachable.

## R CMD check results

0 errors | 0 warnings | 0 notes

Checked on win-builder (R-devel) and the macOS builder: Status OK on both.

The URL check may report 403 (Forbidden) for https://genius.com/Eminem-lose-yourself-lyrics
(README.md) and https://wordnet.princeton.edu (vignette). Both URLs are valid;
the sites block automated requests.
