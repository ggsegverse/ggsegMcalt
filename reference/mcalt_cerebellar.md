# MCALT Cerebellar Atlas

Cerebellar parcellation from the Mayo Clinic Adult Lifespan Template
(MCALT) ADIR122 atlas, drawn on the SUIT flatmap. Covers the lobules of
both hemispheres and the vermis; the brain stem is in
[`mcalt_subcortical()`](https://ggsegverse.github.io/ggsegMcalt/reference/mcalt_subcortical.md).

## Usage

``` r
mcalt_cerebellar()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (cerebellar).

## References

Schwarz CG, et al. (2017). Alzheimer's & Dementia, 13(7):P1071.
[doi:10.1016/j.jalz.2017.06.1071](https://doi.org/10.1016/j.jalz.2017.06.1071)

## See also

Other ggseg_atlases:
[`mcalt_cortical()`](https://ggsegverse.github.io/ggsegMcalt/reference/mcalt_cortical.md),
[`mcalt_subcortical()`](https://ggsegverse.github.io/ggsegMcalt/reference/mcalt_subcortical.md)

## Examples

``` r
mcalt_cerebellar()
#> 
#> ── mcalt_cerebellar ggseg atlas ────────────────────────────────────────────────
#> Type: cerebellar
#> Regions: 17
#> Hemispheres: left, right, midline
#> Views: flatmap
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (vertices)
#> ────────────────────────────────────────────────────────────────────────────────
#>     hemi           region                  label          display
#> 1   left cerebellum crus1  left_Cerebellum_Crus1 Cerebellum_Crus1
#> 2  right cerebellum crus1 right_Cerebellum_Crus1 Cerebellum_Crus1
#> 3   left cerebellum crus2  left_Cerebellum_Crus2 Cerebellum_Crus2
#> 4  right cerebellum crus2 right_Cerebellum_Crus2 Cerebellum_Crus2
#> 5   left     cerebellum 3      left_Cerebellum_3     Cerebellum_3
#> 6  right     cerebellum 3     right_Cerebellum_3     Cerebellum_3
#> 7   left   cerebellum 4 5    left_Cerebellum_4_5   Cerebellum_4_5
#> 8  right   cerebellum 4 5   right_Cerebellum_4_5   Cerebellum_4_5
#> 9   left     cerebellum 6      left_Cerebellum_6     Cerebellum_6
#> 10 right     cerebellum 6     right_Cerebellum_6     Cerebellum_6
#> ... with 16 more rows
if (FALSE) plot(mcalt_cerebellar()) # \dontrun{}
```
