#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=04:00:00
#SBATCH --output=slurm-salmon-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Quantify transcript abundance for one sample using Salmon
#
# Usage:
# sbatch scripts/salmon_quant.sh <R1 FASTQ> <R2 FASTQ> <Salmon index> <output dir>

read1="$1"
read2="$2"
salmon_index="$3"
outdir="$4"

echo "# Starting script salmon_quant.sh"
date
echo "# Read 1: $read1"
echo "# Read 2: $read2"
echo "# Salmon index: $salmon_index"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

# Placeholder command
#
# salmon quant \
#   -i "$salmon_index" \
#   -l A \
#   -1 "$read1" \
#   -2 "$read2" \
#   -o "$outdir"

echo "# Salmon quantification workflow will be completed later."

echo
echo "# Successfully finished script salmon_quant.sh"
date