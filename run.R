#!/usr/bin/env Rscript

parse_args <- function(args) {
  result <- list(
    output_dir = NULL,
    name = NULL,
    data_sce = NULL,
    output = NULL,
    k = 20L,
    prop = 0.2,
    order = 2L,
    d = 10L,
    min_cells_per_sample = 3L
  )

  i <- 1L
  while (i <= length(args)) {
    key <- args[i]
    if (i == length(args)) stop("Missing value for argument: ", key)
    value <- args[i + 1L]

    if (key == "--output") {
      result$output <- c(result$output, value)
    } else {
      field <- switch(
        key,
        "--output_dir" = "output_dir",
        "--name" = "name",
        "--data.sce" = "data_sce",
        "--k" = "k",
        "--prop" = "prop",
        "--order" = "order",
        "--d" = "d",
        "--min_cells_per_sample" = "min_cells_per_sample",
        stop("Unknown argument: ", key)
      )

      if (field %in% c("k", "order", "d", "min_cells_per_sample")) {
        value <- as.integer(value)
      }
      if (field == "prop") value <- as.numeric(value)
      result[[field]] <- value
    }
    i <- i + 2L
  }

  for (field in c("output_dir", "name", "data_sce")) {
    if (is.null(result[[field]])) stop("Missing required argument: ", field)
  }

  result
}

args <- parse_args(commandArgs(trailingOnly = TRUE))

script_arg <- grep("^--file=", commandArgs(), value = TRUE)
module_dir <- if (length(script_arg)) {
  dirname(normalizePath(sub("^--file=", "", script_arg[1])))
} else {
  getwd()
}

setwd(module_dir)
source(file.path(module_dir, "src", "main.R"))
process_data(args)
