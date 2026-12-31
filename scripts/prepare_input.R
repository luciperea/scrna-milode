prepare_sce <- function(sce) {
  cd <- colData(sce)

  if (!"sample" %in% colnames(cd) && "Batch" %in% colnames(cd)) {
    sce$sample <- as.character(sce$Batch)
  }

  if (!"condition" %in% colnames(cd) && "type" %in% colnames(cd)) {
    sce$condition <- as.character(sce$type)
  }

  if (!"embedding" %in% reducedDimNames(sce) &&
      "pca.corrected" %in% reducedDimNames(sce)) {
    reducedDim(sce, "embedding") <- reducedDim(sce, "pca.corrected")
  }

  stopifnot(
    "sample" %in% colnames(colData(sce)),
    "condition" %in% colnames(colData(sce)),
    "embedding" %in% reducedDimNames(sce),
    !anyNA(sce$sample),
    !anyNA(sce$condition),
    setequal(unique(as.character(sce$condition)),
             c("reference", "query"))
  )

  sce$sample <- factor(as.character(sce$sample))
  sce$condition <- factor(
    as.character(sce$condition),
    levels = c("reference", "query")
  )

  sce
}
