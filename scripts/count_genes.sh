#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=4
#SBATCH --time=02:00:00
#SBATCH --output=slurm-counts-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Generate gene counts from one alignment file
#
# Usage:
# sbatch scripts/count_genes.sh <BAM file> <annotation GTF> <output dir>

bam="$1"
gtf="$2"
outdir="$3"

echo "# Starting script count_genes.sh"
date
echo "# BAM file: $bam"
echo "# Annotation: $gtf"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

# Placeholder command
#
# featureCounts \
#   -a "$gtf" \
#   -o "$outdir/gene_counts.txt" \
#   "$bam"

echo "# Gene counting workflow will be completed later."

echo
echo "# Successfully finished script count_genes.sh"
date