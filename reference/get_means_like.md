# Get dataframe for words with similar meaning.

Get dataframe for words with similar meaning.

## Usage

``` r
get_means_like(word = "test", return_type = "df", limit = 10)
```

## Arguments

- word:

  to get similar meaning with.

- return_type:

  type to return. Options are:

  - 'df' for data.frame.

  - 'word' for a single word.

  - 'random_word' or 'random word' or 'rand' for a random word.

  - 'vector' for a vector of words.

- limit:

  max number of words to return.

## Value

data with words of similar meaning.

## Examples

``` r
get_means_like("test")
#>              word score                             tags
#> 1           assay 51426 syn, n, results_type:primary_rel
#> 2           check 51426                           syn, n
#> 3       empirical 51426                           syn, n
#> 4           essay 51426                           syn, n
#> 5            exam 51426                      syn, n, ant
#> 6     examination 51426                           syn, n
#> 7         examine 51426                           syn, n
#> 8    experimental 51426                           syn, n
#> 9     mental test 51426                           syn, n
#> 10 mental testing 51426                           syn, n

get_means_like("test", limit = 10)
#>              word score                             tags
#> 1           assay 51426 syn, n, results_type:primary_rel
#> 2           check 51426                           syn, n
#> 3       empirical 51426                           syn, n
#> 4           essay 51426                           syn, n
#> 5            exam 51426                      syn, n, ant
#> 6     examination 51426                           syn, n
#> 7         examine 51426                           syn, n
#> 8    experimental 51426                           syn, n
#> 9     mental test 51426                           syn, n
#> 10 mental testing 51426                           syn, n
```
