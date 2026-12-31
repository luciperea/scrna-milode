# MiloDE OmniBenchmark Module

This repository contains the MiloDE module for the project
"Benchmarking Local Differential Expression Methods in scRNA-seq Data".

## Requirements

- Conda or Miniforge
- R 4.4
- OmniBenchmark 0.8.3
- The MiloDE R package and its dependencies

## Installation

Create the Conda environment using the environment file provided in the
main benchmark repository:

```bash
conda env create -f envs/r_milode.yml
```bash
conda activate milode-r
Rscript scripts/install_milode.R
## Input data

The module expects a SingleCellExperiment object (.rds) containing:

- Gene expression counts
- Sample information (Batch)
- Condition information (type), with reference and query labels
- A corrected PCA embedding (pca.corrected)

The module prepares these fields internally for MiloDE.

## Running the module

OmniBenchmark executes the module through run.R.

Parameters:

| Parameter | Default |
|---|---:|
| k | 20 |
| prop | 0.2 |
| order | 2 |
| d | 10 |
| min_cells_per_sample | 3 |

Example:

Rscript run.R --output_dir test_output --name milode_test --data.sce /path/to/input_sce.rds --k 20 --prop 0.2 --order 2 --d 10 --min_cells_per_sample 3

The output is a tab-separated file containing gene identifiers and whether each gene was tested in at least one neighbourhood.

## Citation

See CITATION.cff for citation information.

## License

GPL-3.0-or-later.
