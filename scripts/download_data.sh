#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=2
#SBATCH --time=02:00:00
#SBATCH --output=slurm_logs/slurm-download-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Download one RNA-seq sample from NCBI SRA
#
# Usage:
# sbatch scripts/download_data.sh <SRR accession> <output dir>

srr="$1"
outdir="$2"

module load sratoolkit/3.0.2

echo "# Starting script download_data.sh"
date
echo "# SRA accession: $srr"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

prefetch \
    --output-directory "$outdir" \
    "$srr"

echo
echo "# Successfully finished script download_data.sh"
date