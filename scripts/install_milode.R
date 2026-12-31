if (!requireNamespace("remotes", quietly = TRUE)) {
  stop("Package 'remotes' is missing. Install it through Conda first.")
}

# Install the CRAN dependency if needed.
if (!requireNamespace("RcppGreedySetCover", quietly = TRUE)) {
  install.packages(
    "RcppGreedySetCover",
    repos = "https://cloud.r-project.org"
  )
}

required <- c(
  "MatrixGenerics", "sparseMatrixStats", "tester",
  "parsnip", "recipes", "rsample", "yardstick",
  "pbmcapply", "glmnet", "randomForest", "miloR",
  "SingleCellExperiment", "edgeR", "BiocParallel"
)

missing <- required[
  !vapply(required, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing) > 0) {
  stop("Missing dependencies: ", paste(missing, collapse = ", "))
}

# Install the tested Augur version.
remotes::install_github(
  "neurorestore/Augur",
  ref = "b252b84e4af687d9817813b1db409267eb44ec3f",
  dependencies = FALSE,
  upgrade = "never"
)

# Install the tested MiloDE version.
remotes::install_github(
  "MarioniLab/miloDE",
  ref = "8e3c91fe961797eaef76f4a395977e8ba11150dd",
  dependencies = FALSE,
  upgrade = "never"
)

stopifnot(
  requireNamespace("Augur", quietly = TRUE),
  requireNamespace("miloDE", quietly = TRUE)
)

cat("Augur:", as.character(packageVersion("Augur")), "\n")
cat("miloDE:", as.character(packageVersion("miloDE")), "\n")
cat("Installation successful.\n")
