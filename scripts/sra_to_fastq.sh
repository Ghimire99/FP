#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --time=06:00:00
#SBATCH --output=slurm-sra_to_fastq-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Convert one SRA file to paired-end FASTQ files
#
# Usage:
# sbatch scripts/sra_to_fastq.sh <sra file> <output dir>

srafile="$1"
outdir="$2"

module load sratoolkit/3.0.2

echo "# Starting script sra_to_fastq.sh"
date
echo "# Input SRA file: $srafile"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

fasterq-dump \
    --split-files \
    --threads 8 \
    --outdir "$outdir" \
    "$srafile"

gzip "$outdir"/*.fastq

echo
echo "# Successfully finished script sra_to_fastq.sh"
date