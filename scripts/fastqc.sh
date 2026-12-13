#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=4
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --output=slurm_logs/slurm-fastqc-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Run FastQC on one paired-end RNA-seq sample
#
# Usage:
# sbatch scripts/fastqc.sh <R1 FASTQ file> <R2 FASTQ file> <output dir>

read1="$1"
read2="$2"
outdir="$3"

# Check input files
if [[ ! -f "$read1" ]]; then
    echo "ERROR: Read 1 FASTQ file not found: $read1"
    exit 1
fi

if [[ ! -f "$read2" ]]; then
    echo "ERROR: Read 2 FASTQ file not found: $read2"
    exit 1
fi

module load fastqc/0.12.1

echo "# Starting script fastqc.sh"
date
echo "# Read 1: $read1"
echo "# Read 2: $read2"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

fastqc \
    --threads "${SLURM_CPUS_PER_TASK:-4}" \
    --outdir "$outdir" \
    "$read1" \
    "$read2"

echo
echo "# Used FastQC version:"
fastqc --version
echo "# Successfully finished script fastqc.sh"
date