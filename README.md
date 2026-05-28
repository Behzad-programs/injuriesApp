
<!-- README.md is generated from README.Rmd. Please edit that file -->

# injuriesApp

<!-- badges: start -->
<!-- badges: end -->

injuriesApp is an R package that demonstrates numerical and graphical
summaries of each variable in the Injuries dataset in one tab and shows
all the narratives for each location in another tab. We did this by
developing a Shiny app that creates the two tabs. In the first tab, a
dropdown option lets us select one of the variables and then see its
numerical and graphical summary. In the second tab, the dropdown option
is for selecting a location and then viewing the relevant narratives.

## Installation

You can install the development version of injuriesApp from GitHub like
this:

``` r
# install.packages("devtools")
devtools::install_github("Behzad-programs/injuriesApp")
```

## How to use

After installation, you can launch the app with:

``` r
library(injuriesApp)
injuriesApp()
```
