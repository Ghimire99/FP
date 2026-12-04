#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=04:00:00
#SBATCH --output=slurm-trimgalore-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Trim adapters and low-quality bases from one paired-end sample
#
# Usage:
# sbatch scripts/trim_galore.sh <R1 FASTQ> <R2 FASTQ> <output dir>

read1="$1"
read2="$2"
outdir="$3"

echo "# Starting script trim_galore.sh"
date
echo "# Read 1: $read1"
echo "# Read 2: $read2"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

# Placeholder command
# trim_galore --paired "$read1" "$read2" --output_dir "$outdir"

echo "# TrimGalore workflow will be completed later."

echo
echo "# Successfully finished script trim_galore.sh"
date