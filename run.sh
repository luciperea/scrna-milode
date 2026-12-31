#!/bin/bash
set -euo pipefail

MODULE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec Rscript "$MODULE_DIR/src/main.R" "$@"
