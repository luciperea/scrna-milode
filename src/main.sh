#!/bin/bash

# Main functions for the OmniBenchmark module

# Process data using parsed command-line arguments
#
# Expects global variables to be set:
#   - OUTPUT_DIR: Output directory path
#   - NAME: Module name
#   - DATA_SCE: Array of input files for data.sce (CLI: --data.sce)
#
# Note: Input IDs with dots (e.g., 'data.raw') are converted to underscores and
#   uppercased in bash variable names (e.g., 'DATA_RAW') but preserve dots in CLI args.
process_data() {
    # Create output directory if needed
    mkdir -p "$OUTPUT_DIR"

    echo "Processing module: $NAME"

    # Access stage inputs
    echo "  data.sce: ${#DATA_SCE[@]} file(s)"
    for file in "${DATA_SCE[@]}"; do
        echo "    - $file"
    done

    # TODO: Implement your processing logic here
    # Example: Read inputs, process, write outputs

    # Write a simple output file
    local output_file="$OUTPUT_DIR/${NAME}_result.txt"
    {
        echo "Processed module: $NAME"
        echo "data.sce: ${#DATA_SCE[@]} file(s)"
    } > "$output_file"

    echo "Results written to: $output_file"
}
