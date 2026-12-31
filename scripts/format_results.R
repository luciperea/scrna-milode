format_results <- function(result, genes) {

  tested_genes <- unique(as.character(
    result$gene[result$test_performed %in% TRUE]
  ))

  data.frame(
    gene = genes,
    padj = NA_real_,
    tested = genes %in% tested_genes,
    stringsAsFactors = FALSE
  )
}
