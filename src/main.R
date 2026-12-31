#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(SingleCellExperiment)
  library(miloDE)
})

source("scripts/prepare_input.R")
source("scripts/run_milode.R")
source("scripts/format_results.R")

process_data <- function(args) {

  dir.create(args$output_dir, recursive = TRUE, showWarnings = FALSE)

  message("Reading input SCE: ", args$data_sce)
  sce <- readRDS(args$data_sce)

  sce <- prepare_sce(sce)

  message("Input dimensions: ", nrow(sce), " genes x ",
          ncol(sce), " cells")

  message("Cells by condition:")
  print(table(sce$condition))

  message("Samples by condition:")
  print(unique(data.frame(
    sample = sce$sample,
    condition = sce$condition
  )))

  result <- run_milode(
    sce,
    k = args$k,
    prop = args$prop,
    order = args$order,
    d = args$d,
    min_cells_per_sample = args$min_cells_per_sample
  )

  de_genes <- format_results(result, rownames(sce))

  output_file <- NULL

  if (!is.null(args$output)) {
    matched <- args$output[
      grepl("^methods\\.de_genes=", args$output)
    ]

    if (length(matched) > 0) {
      output_file <- sub(
        "^methods\\.de_genes=",
        "",
        matched[1]
      )
    }
  }

  if (is.null(output_file)) {
    output_file <- file.path(
      args$output_dir,
      paste0(args$name, ".de_genes.tsv")
    )
  }

  dir.create(
    dirname(output_file),
    recursive = TRUE,
    showWarnings = FALSE
  )

  write.table(
    de_genes,
    file = output_file,
    sep = "\t",
    quote = FALSE,
    row.names = FALSE
  )

  message("Wrote ", nrow(de_genes),
          " gene results to: ", output_file)

  message("Genes tested in at least one neighbourhood: ",
          sum(de_genes$tested))
}
