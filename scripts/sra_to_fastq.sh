#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=06:00:00
#SBATCH --output=slurm_logs/slurm-sra_to_fastq-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Convert one SRA file to compressed paired-end FASTQ files
#
# Usage:
# sbatch scripts/sra_to_fastq.sh <sra file> <output dir>

srafile="$1"
outdir="$2"

if [[ ! -f "$srafile" ]]; then
    echo "ERROR: SRA file not found: $srafile"
    exit 1
fi

module load sratoolkit/3.0.2

echo "# Starting script sra_to_fastq.sh"
date
echo "# Input SRA file: $srafile"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

sample=$(basename "$srafile" .sra)

fasterq-dump \
    --split-files \
    --threads "${SLURM_CPUS_PER_TASK:-8}" \
    --temp "${TMPDIR:-/tmp}" \
    --outdir "$outdir" \
    "$srafile"

gzip "$outdir"/"${sample}"*.fastq

echo
echo "# Successfully finished script sra_to_fastq.sh"
date