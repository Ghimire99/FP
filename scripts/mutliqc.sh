#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=2
#SBATCH --time=01:00:00
#SBATCH --output=slurm-multiqc-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Summarize quality-control reports with MultiQC
#
# Usage:
# sbatch scripts/multiqc.sh <input dir> <output dir>

indir="$1"
outdir="$2"

echo "# Starting script multiqc.sh"
date
echo "# Input directory: $indir"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

# To be updated with either a container or module
multiqc \
    "$indir" \
    --outdir "$outdir"

echo
echo "# Successfully finished script multiqc.sh"
date