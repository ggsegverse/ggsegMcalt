# ggsegMcalt

MCALT (Mayo Clinic Adult Lifespan Template) atlas for the ggsegverse.

## Installation

We recommend installing the ggseg-atlases through the ggseg
[r-universe](https://ggsegverse.r-universe.dev/#builds):

``` r

options(repos = c(
  ggsegverse = "https://ggsegverse.r-universe.dev",
  CRAN = "https://cloud.r-project.org"
))

install.packages("ggsegMcalt")
```

You can install this package from [GitHub](https://github.com/) with:

``` r

# install.packages("pak")
pak::pak("ggsegverse/ggsegMcalt")
```

## Cortical atlas

``` r

library(ggseg)
library(ggseg.formats)
library(ggsegMcalt)

plot(mcalt_cortical())
```

![](reference/figures/README-cortical-1.png)

## Subcortical atlas

``` r

plot(mcalt_subcortical())
```

![](reference/figures/README-subcortical-1.png)

## Data source

Schwarz CG et al. (2017). The Mayo Clinic Adult Lifespan Template
(MCALT): Better quantification across the lifespan. *Alzheimer’s &
Dementia*, 13(7), P93-P94.
[doi:10.1016/j.jalz.2017.06.1071](https://doi.org/10.1016/j.jalz.2017.06.1071)
