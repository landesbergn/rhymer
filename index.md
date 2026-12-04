# rhymer

[![R-CMD-check](https://github.com/landesbergn/rhymer/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/landesbergn/rhymer/actions/workflows/R-CMD-check.yaml)
[![Codecov test
coverage](https://codecov.io/gh/landesbergn/rhymer/graph/badge.svg)](https://app.codecov.io/gh/landesbergn/rhymer)
[![CRAN_Status_Badge](https://www.r-pkg.org/badges/version/rhymer)](https://cran.r-project.org/package=rhymer)
[![](https://cranlogs.r-pkg.org/badges/grand-total/rhymer)](https://cran.r-project.org/package=rhymer)

### Overview

The goal of `rhymer` is to get rhyming and other related words through
the [Datamuse API](https://www.datamuse.com/api/). This package includes
basic functions to get rhymes and other similar words based on meaning,
spelling, or sound.

## Installation

``` r

install.packages("rhymer")

# Or the the development version from GitHub:
# install.packages("devtools")
devtools::install_github("landesbergn/rhymer")
```

## Example

They say nothing rhymes with *orange*…

``` r

get_rhyme("orange", return_type = "word")
#> [1] "door hinge"
```

Feeling down? How about this cloud of words with similar meaning to
*happy*:

``` r

word_data <- get_means_like("happy", return_type = "df")
wordcloud::wordcloud(words = word_data$word, 
                     freq = word_data$score, 
                     colors = c("lightsteelblue1","lightsteelblue2","lightsteelblue3","lightsteelblue"))
```

![](reference/figures/README-example2-1.png)

``` R
#> Warning in wordcloud::wordcloud(words = word_data$word, freq = word_data$score,
#> : euphoric could not be fit on page. It will not be plotted.
```

Eminem wrote the classic rap song [‘Lose
Yourself’](https://genius.com/Eminem-lose-yourself-lyrics), but could it
be better with `rhymer`?

``` r

glue::glue("
  His palms are sweaty
  Knees weak arms are {get_rhyme('sweaty', return_type = 'word', num_syl = 2)}

  There's vomit on his sweater already
  Mom's {get_rhyme('already', return_type = 'word', num_syl = 3)}
")
#> His palms are sweaty
#> Knees weak arms are petty
#> 
#> There's vomit on his sweater already
#> Mom's unsteady
```

## Main functions

`rhymer` has 4 main functions that allow you to get data on related
words through the Datamuse API.

They are:

- [`get_rhyme()`](https://landesbergn.github.io/rhymer/reference/get_rhyme.md) -
  a function to get rhyming words  
- [`get_means_like()`](https://landesbergn.github.io/rhymer/reference/get_means_like.md) -
  a function to get words with similar meaning  
- [`get_sounds_like()`](https://landesbergn.github.io/rhymer/reference/get_sounds_like.md) -
  a function to get words that sound similar  
- [`get_spelled_like()`](https://landesbergn.github.io/rhymer/reference/get_spelled_like.md) -
  a function to get words that are spelled similarly

There is also a more flexible function
[`get_other_related()`](https://landesbergn.github.io/rhymer/reference/get_other_related.md)
that allows you to use the API to get data on other related words using
a series of ‘codes’ described on the [Datamuse API
website](https://www.datamuse.com/api/).

Each function takes the basic arguments of:

- `word` the word to base results on  
- `return_type` what type of data return (options are *df* for a data
  frame, *vector* for a vector, *word* for a single word, and
  *random_word* for a random word)  
- `limit` max number of related words to return

[`get_rhyme()`](https://landesbergn.github.io/rhymer/reference/get_rhyme.md)
and
[`get_sounds_like()`](https://landesbergn.github.io/rhymer/reference/get_sounds_like.md)
also have special helpers for the number of syllables to return called
`num_syl`.
