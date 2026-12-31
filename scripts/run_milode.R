run_milode <- function(sce, k = 20, prop = 0.2,
                       order = 2, d = 10,
                       min_cells_per_sample = 3) {

  embedding_dims <- ncol(reducedDim(sce, "embedding"))
  d_use <- min(d, embedding_dims)

  message("Assigning MiloDE neighbourhoods...")

  sce <- assign_neighbourhoods(
    sce,
    reducedDim_name = "embedding",
    k = k,
    prop = prop,
    order = order,
    filtering = TRUE,
    d = d_use
  )

  message("Testing differential expression...")

  result <- de_test_neighbourhoods(
    sce,
    sample_id = "sample",
    design = ~condition,
    covariates = "condition",
    min_n_cells_per_sample = min_cells_per_sample,
    output_type = "data.frame"
  )

  if (is.null(result) || nrow(result) == 0) {
    stop("MiloDE returned no neighbourhood-level results.")
  }

  result
}
