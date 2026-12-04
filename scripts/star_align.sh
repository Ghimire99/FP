#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=08:00:00
#SBATCH --output=slurm-star-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Align one paired-end sample to the chicken reference genome using STAR
#
# Usage:
# sbatch scripts/star_align.sh <R1 FASTQ> <R2 FASTQ> <STAR index> <output dir>

read1="$1"
read2="$2"
star_index="$3"
outdir="$4"

echo "# Starting script star_align.sh"
date
echo "# Read 1: $read1"
echo "# Read 2: $read2"
echo "# STAR index: $star_index"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

# Placeholder STAR command
#
# STAR \
#   --genomeDir "$star_index" \
#   --readFilesIn "$read1" "$read2"

echo "# STAR alignment workflow will be completed later."

echo
echo "# Successfully finished script star_align.sh"
date