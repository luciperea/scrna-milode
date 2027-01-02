
format_results <- function(result, gene_ids) {
  
  # A gene is tested if at least one neighbourhood test was performed
  valid <- result$test_performed %in% TRUE
  tested_genes <- unique(result$gene[valid])
  tested <- gene_ids %in% tested_genes
  
  # Convert p-values to absolute Z-score contributions
  p_to_z <- function(p) {
    p <- p[is.finite(p)]
    if (length(p) == 0) return(numeric(0))
    
    p <- pmin(pmax(p, .Machine$double.xmin), 1)
    abs(stats::qnorm(p / 2, lower.tail = FALSE))
  }
  
  score <- vapply(gene_ids, function(g) {
    p <- result$pval[valid & result$gene == g]
    z <- p_to_z(p)
    if (length(z) == 0) return(NA_real_)
    sum(z)
  }, numeric(1))
  
  score_adj <- vapply(gene_ids, function(g) {
    p <- result$pval_corrected_across_nhoods[
      valid & result$gene == g
    ]
    z <- p_to_z(p)
    if (length(z) == 0) return(NA_real_)
    sum(z)
  }, numeric(1))
  
  # Reproduce the original gene-level minimum-p-value procedure
  genes_in_result <- unique(result$gene)
  best_p <- vapply(genes_in_result, function(g) {
    p <- result$pval_corrected_across_nhoods[result$gene == g]
    p <- p[is.finite(p)]
    
    if (length(p) == 0) return(1)
    min(p)
  }, numeric(1))
  
  fdr <- stats::p.adjust(best_p, method = "BH")
  
  padj <- rep(NA_real_, length(gene_ids))
  names(fdr) <- genes_in_result
  matched <- match(gene_ids, names(fdr))
  has_result <- !is.na(matched)
  padj[has_result] <- fdr[matched[has_result]]
  
  # Keep untested genes untested in the output
  score[!tested] <- NA_real_
  score_adj[!tested] <- NA_real_
  
  data.frame(
    gene = gene_ids,
    padj = padj,
    tested = tested,
    score = score,
    score_adj = score_adj,
    stringsAsFactors = FALSE
  )
}
