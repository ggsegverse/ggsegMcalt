atlases <- list(
  mcalt_cortical = mcalt_cortical(),
  mcalt_subcortical = mcalt_subcortical(),
  mcalt_cerebellar = mcalt_cerebellar()
)

describe("mcalt atlas structure", {
  it("is a valid ggseg_atlas object", {
    for (atlas in atlases) {
      expect_s3_class(atlas, "ggseg_atlas")
      expect_true(is_ggseg_atlas(atlas))
    }
  })

  it("has required core columns", {
    for (atlas in atlases) {
      expect_true(all(
        c("hemi", "region", "label") %in%
          names(ggseg.formats::atlas_core(atlas))
      ))
    }
  })

  it("has valid hemisphere values", {
    for (atlas in atlases) {
      hemis <- unique(ggseg.formats::atlas_core(atlas)$hemi)
      expect_true(
        all(hemis[!is.na(hemis)] %in% c("left", "right", "midline"))
      )
    }
  })

  it("has atlas name and type", {
    expect_equal(ggseg.formats::atlas_type(atlases$mcalt_cortical), "cortical")
    expect_equal(
      ggseg.formats::atlas_type(atlases$mcalt_subcortical),
      "subcortical"
    )
    expect_equal(
      ggseg.formats::atlas_type(atlases$mcalt_cerebellar),
      "cerebellar"
    )
    for (atlas in atlases) {
      expect_true(nchar(ggseg.formats::atlas_name(atlas)) > 0)
    }
  })

  it("has non-empty core", {
    expect_equal(
      length(ggseg.formats::atlas_labels(atlases$mcalt_cortical)),
      80
    )
    expect_equal(
      length(ggseg.formats::atlas_labels(atlases$mcalt_subcortical)),
      16
    )
    expect_equal(
      length(ggseg.formats::atlas_labels(atlases$mcalt_cerebellar)),
      26
    )
  })
})

describe("mcalt 3D rendering support", {
  it("has a mesh per subcortical structure", {
    meshes <- ggseg.formats::atlas_meshes(atlases$mcalt_subcortical)
    expect_equal(
      nrow(meshes),
      length(ggseg.formats::atlas_labels(atlases$mcalt_subcortical))
    )
  })

  it("has no mesh large enough to be a whole hemisphere", {
    meshes <- ggseg.formats::atlas_meshes(atlases$mcalt_subcortical)
    vertices <- vapply(meshes$mesh, function(x) nrow(x$vertices), numeric(1))
    expect_lt(max(vertices), 5000)
  })
})

describe("mcalt 2D plotting", {
  it("can be plotted with ggseg", {
    for (atlas in atlases) {
      p <- ggplot2::ggplot() + ggseg::geom_brain(atlas = atlas)
      expect_s3_class(p, "gg")
    }
  })

  it("can be plotted with region fill", {
    for (atlas in atlases) {
      p <- ggplot2::ggplot() +
        ggseg::geom_brain(
          atlas = atlas,
          mapping = ggplot2::aes(fill = region)
        )
      expect_s3_class(p, "gg")
    }
  })
})

describe("mcalt data quality", {
  it("has unique labels per hemisphere", {
    for (atlas in atlases) {
      by_hemi <- split(
        ggseg.formats::atlas_core(atlas)$label,
        ggseg.formats::atlas_core(atlas)$hemi
      )
      for (labels in by_hemi) {
        labels <- labels[!is.na(labels)]
        expect_equal(length(labels), length(unique(labels)))
      }
    }
  })

  it("has no empty region names", {
    for (atlas in atlases) {
      regions <- ggseg.formats::atlas_core(atlas)$region
      expect_true(all(nchar(regions[!is.na(regions)]) > 0))
    }
  })

  it("has a valid hex colour for every region", {
    for (atlas in atlases) {
      expect_true(all(grepl(
        "^#[0-9A-Fa-f]{6}$",
        ggseg.formats::atlas_palette(atlas)
      )))
    }
  })

  it("keeps context geometry out of the core and palette", {
    for (atlas in atlases) {
      expect_false(any(grepl(
        "unknown|cortex_",
        ggseg.formats::atlas_core(atlas)$label
      )))
      expect_false(any(grepl(
        "unknown|cortex_",
        names(ggseg.formats::atlas_palette(atlas))
      )))
    }
  })
})

describe("mcalt cerebellum", {
  it("holds the 26 cerebellar lobules and nothing else", {
    display <- ggseg.formats::atlas_display(atlases$mcalt_cerebellar)
    expect_length(display, 26)
    expect_true(all(grepl("^(Cerebellum|Vermis)", display)))
  })

  it("keeps the vermis on the cerebellum, on its own hemisphere", {
    hemis <- ggseg.formats::atlas_core(atlases$mcalt_cerebellar)$hemi
    expect_equal(sum(hemis == "midline"), 8)
    expect_equal(sum(hemis == "left"), 9)
    expect_equal(sum(hemis == "right"), 9)
  })

  it("keeps the brain stem with the subcortical structures", {
    subcortical <- ggseg.formats::atlas_display(atlases$mcalt_subcortical)
    expect_true(all(c("Pons", "Dorsal_Mesopontine") %in% subcortical))
    expect_false(any(grepl("^(Cerebellum|Vermis)", subcortical)))
  })

  it("gives each structure one colour, shared by its two sides", {
    palette <- ggseg.formats::atlas_palette(atlases$mcalt_cerebellar)
    expect_length(unique(palette), 17)
  })
})
