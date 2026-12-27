# MCALT Cortical Atlas

Cortical parcellation from the Mayo Clinic Adult Lifespan Template
(MCALT) ADIR122 atlas.

## Usage

``` r
mcalt_cortical()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (cortical).

## References

Schwarz CG, et al. (2017). Alzheimer's & Dementia, 13(7):P1071.
[doi:10.1016/j.jalz.2017.06.1071](https://doi.org/10.1016/j.jalz.2017.06.1071)

## See also

Other ggseg_atlases:
[`mcalt_cerebellar()`](https://ggsegverse.github.io/ggsegMcalt/reference/mcalt_cerebellar.md),
[`mcalt_subcortical()`](https://ggsegverse.github.io/ggsegMcalt/reference/mcalt_subcortical.md)

## Examples

``` r
mcalt_cortical()
#> 
#> ── mcalt_cortical ggseg atlas ──────────────────────────────────────────────────
#> Type: cortical
#> Regions: 40
#> Hemispheres: left, right
#> Views: inferior, lateral, medial, superior
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (vertices)
#> ────────────────────────────────────────────────────────────────────────────────
#>    hemi           region                 label          display
#> 1  left       precentral       lh_Precentral_L       Precentral
#> 2  left      frontal sup      lh_Frontal_Sup_L      Frontal_Sup
#> 3  left  frontal sup orb  lh_Frontal_Sup_Orb_L  Frontal_Sup_Orb
#> 4  left      frontal mid      lh_Frontal_Mid_L      Frontal_Mid
#> 5  left  frontal mid orb  lh_Frontal_Mid_Orb_L  Frontal_Mid_Orb
#> 6  left frontal inf oper lh_Frontal_Inf_Oper_L Frontal_Inf_Oper
#> 7  left  frontal inf tri  lh_Frontal_Inf_Tri_L  Frontal_Inf_Tri
#> 8  left  frontal inf orb  lh_Frontal_Inf_Orb_L  Frontal_Inf_Orb
#> 9  left    rolandic oper    lh_Rolandic_Oper_L    Rolandic_Oper
#> 10 left  supp motor area  lh_Supp_Motor_Area_L  Supp_Motor_Area
#> ... with 70 more rows
if (FALSE) plot(mcalt_cortical()) # \dontrun{}
```
