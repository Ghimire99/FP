#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=04:00:00
#SBATCH --output=slurm_logs/slurm-salmon-index-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Build a Salmon transcriptome index from a reference transcript FASTA file
#
# Usage:
# sbatch scripts/salmon_index.sh <transcript FASTA> <output index dir>

SALMON_CONTAINER=oras://community.wave.seqera.io/library/salmon:2.8.0--3c08cbdc1b311e75

transcript_fasta="$1"
index_dir="$2"

# Check input file
if [[ ! -f "$transcript_fasta" ]]; then
    echo "ERROR: Transcript FASTA file not found: $transcript_fasta"
    exit 1
fi

echo "# Starting script salmon_index.sh"
date
echo "# Transcript FASTA: $transcript_fasta"
echo "# Index directory: $index_dir"
echo

mkdir -p "$index_dir"

apptainer exec "$SALMON_CONTAINER" salmon index \
    --transcripts "$transcript_fasta" \
    --index "$index_dir" \
    --threads "${SLURM_CPUS_PER_TASK:-8}"

echo
echo "# Successfully finished script salmon_index.sh"
date