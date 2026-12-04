# Extract content from Datamuse API call.

Extract content from Datamuse API call.

## Usage

``` r
get_content(full_path, return_type = "df", limit = 10)
```

## Arguments

- full_path:

  API path to append to Datamuse API endpoint.

- return_type:

  type to return. Options are:

  - 'df' for data.frame.

  - 'word' for a single word.

  - 'random_word' or 'random word' or 'rand' for a random word.

  - 'vector' for a vector of words.

- limit:

  max number of rows to return from the content dataframe.

## Value

content returned from API call.

## Examples

``` r
get_content("/words?rel_rhy=test", limit = 5)
#>         word score numSyllables
#> 1   manifest 56054            3
#> 2      crest 41070            1
#> 3     detest 37033            2
#> 4 distressed 29032            2
#> 5       jest 26039            1

get_content("/words?ml=test", limit = 20)
#>                 word score                             tags
#> 1              assay 51426 syn, n, results_type:primary_rel
#> 2              check 51426                           syn, n
#> 3          empirical 51426                           syn, n
#> 4              essay 51426                           syn, n
#> 5               exam 51426                      syn, n, ant
#> 6        examination 51426                           syn, n
#> 7            examine 51426                           syn, n
#> 8       experimental 51426                           syn, n
#> 9        mental test 51426                           syn, n
#> 10    mental testing 51426                           syn, n
#> 11             model 51426                           syn, n
#> 12             pilot 51426                           syn, n
#> 13             prove 51426                           syn, n
#> 14 psychometric test 51426                           syn, n
#> 15              quiz 51426                      syn, n, ant
#> 16               run 51426                           syn, n
#> 17            screen 51426                           syn, n
#> 18             trial 51426                           syn, n
#> 19               try 51426                           syn, n
#> 20           try out 51426                           syn, v
```
