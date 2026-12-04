#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=4
#SBATCH --time=01:00:00
#SBATCH --output=slurm-fastqc-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Run FastQC on one paired-end RNA-seq sample
#
# Usage:
# sbatch scripts/fastqc.sh <R1 FASTQ file> <R2 FASTQ file> <output dir>

read1="$1"
read2="$2"
outdir="$3"

module load fastqc/0.12.1

echo "# Starting script fastqc.sh"
date
echo "# Read 1: $read1"
echo "# Read 2: $read2"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

fastqc \
    "$read1" \
    "$read2" \
    --outdir "$outdir"

echo
echo "# Used FastQC version:"
fastqc --version
echo "# Successfully finished script fastqc.sh"
date