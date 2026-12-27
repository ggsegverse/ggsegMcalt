# MCALT Subcortical Atlas

Subcortical parcellation from the Mayo Clinic Adult Lifespan Template
(MCALT) ADIR122 atlas. Covers the deep grey structures and the brain
stem; the cerebellum is a separate atlas,
[`mcalt_cerebellar()`](https://ggsegverse.github.io/ggsegMcalt/reference/mcalt_cerebellar.md).

## Usage

``` r
mcalt_subcortical()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (subcortical).

## References

Schwarz CG, et al. (2017). Alzheimer's & Dementia, 13(7):P1071.
[doi:10.1016/j.jalz.2017.06.1071](https://doi.org/10.1016/j.jalz.2017.06.1071)

## See also

Other ggseg_atlases:
[`mcalt_cerebellar()`](https://ggsegverse.github.io/ggsegMcalt/reference/mcalt_cerebellar.md),
[`mcalt_cortical()`](https://ggsegverse.github.io/ggsegMcalt/reference/mcalt_cortical.md)

## Examples

``` r
mcalt_subcortical()
#> 
#> ── mcalt_subcortical ggseg atlas ───────────────────────────────────────────────
#> Type: subcortical
#> Regions: 9
#> Hemispheres: left, right, NA
#> Views: axial_2, coronal_2, sagittal_left
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (meshes)
#> ────────────────────────────────────────────────────────────────────────────────
#>     hemi      region         label     display
#> 1   left   olfactory   Olfactory_L   Olfactory
#> 2  right   olfactory   Olfactory_R   Olfactory
#> 3   left hippocampus Hippocampus_L Hippocampus
#> 4  right hippocampus Hippocampus_R Hippocampus
#> 5   left    amygdala    Amygdala_L    Amygdala
#> 6  right    amygdala    Amygdala_R    Amygdala
#> 7   left     caudate     Caudate_L     Caudate
#> 8  right     caudate     Caudate_R     Caudate
#> 9   left     putamen     Putamen_L     Putamen
#> 10 right     putamen     Putamen_R     Putamen
#> ... with 6 more rows
if (FALSE) plot(mcalt_subcortical()) # \dontrun{}
```
