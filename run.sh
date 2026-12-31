#!/bin/bash

set -euo pipefail

# Source main functions
source "$(dirname "$0")/src/main.sh"

# Parse command line arguments
OUTPUT_DIR=""
NAME=""
DATA_SCE=()

while [[ $# -gt 0 ]]; do
  case $1 in
    --output_dir)
      OUTPUT_DIR="$2"
      shift 2
      ;;
    --name)
      NAME="$2"
      shift 2
      ;;
    --data.sce)
      shift
      # Collect all values until next flag
      while [[ $# -gt 0 ]] && [[ ! "$1" =~ ^-- ]]; do
        DATA_SCE+=("$1")
        shift
      done
      ;;
    *)
      echo "Unknown option $1"
      exit 1
      ;;
  esac
done

# Check required arguments
if [[ -z "$OUTPUT_DIR" || -z "$NAME" ]]; then
    echo "Usage: $0 --output_dir DIR --name NAME [inputs...]"
    exit 1
fi

echo "Output directory: $OUTPUT_DIR"
echo "Module name: $NAME"
echo "data.sce: ${DATA_SCE[@]}"

# TODO: Implement your module logic
# Process the data using main function
process_data
