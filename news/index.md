# Changelog

## ggsegMcalt 2.0.2

- The package describes itself as part of the ggsegverse

## ggsegMcalt 2.0.1

- `region` drops the tokens that name no structure – a hemisphere left
  inside the name, and generic filler like `region`, `parcel` and
  `7networks`. Where the hemisphere was in the name, `region` now groups
  the two sides instead of splitting them
- Auto-derived `display` names are readable: separators become spaces
  and the result is title-cased. Acronyms and designations keep the
  source’s own casing, and a curated `display` is untouched
- `label` is unchanged, so anything keyed on it – as it should be – is
  unaffected

## ggsegMcalt 2.0.0

- All three atlases are rebuilt with the current ggseg.extra pipeline as
  S7 `ggseg_atlas` objects; `$` access no longer works, use the
  ggseg.formats accessors. `region` follows the label/region/display
  contract and `display` keeps the source spelling. Requires
  ggseg.formats \>= 0.0.4.9073
- The subcortical backdrop is the `aseg` cortical ribbon
  (`context_opts = list(silhouette = "aseg")`) instead of a solid mantle
- Regions carry MCALT’s own ADIR122 names (`Precentral_L`, `Vermis_6`,
  …) instead of `region_0021`-style placeholders, and each structure has
  a colour of its own, shared by its two sides; MCALT publishes no
  palette
- Pipeline caches under `data-raw/mcalt/` are no longer tracked
