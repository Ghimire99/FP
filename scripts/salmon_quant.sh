#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=04:00:00
#SBATCH --output=slurm_logs/slurm-salmon_quant-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Quantify transcript expression with Salmon for one paired-end sample
#
# Usage:
# sbatch scripts/salmon_quant.sh <R1 FASTQ file> <R2 FASTQ file> <Salmon index dir> <output dir>

SALMON_CONTAINER=oras://community.wave.seqera.io/library/salmon:2.8.0--3c08cbdc1b311e75

R1="$1"
R2="$2"
index_dir="$3"
outdir="$4"

# Check input files and index directory
if [[ ! -f "$R1" ]]; then
    echo "ERROR: R1 FASTQ file not found: $R1"
    exit 1
fi

if [[ ! -f "$R2" ]]; then
    echo "ERROR: R2 FASTQ file not found: $R2"
    exit 1
fi

if [[ ! -d "$index_dir" ]]; then
    echo "ERROR: Salmon index directory not found: $index_dir"
    exit 1
fi

# Infer sample ID from TrimGalore output
sample_id=$(basename "$R1")
sample_id=${sample_id%%_1_val_1.fq.gz}

echo "# Starting script salmon_quant.sh"
date
echo "# Input R1 FASTQ file:  $R1"
echo "# Input R2 FASTQ file:  $R2"
echo "# Input Salmon index:   $index_dir"
echo "# Output directory:     $outdir"
echo "# Sample ID:            $sample_id"
echo

mkdir -p "$outdir"

apptainer exec "$SALMON_CONTAINER" salmon quant \
    --index "$index_dir" \
    --libType A \
    --mates1 "$R1" \
    --mates2 "$R2" \
    --threads "${SLURM_CPUS_PER_TASK:-8}" \
    --output "$outdir/$sample_id"

echo
echo "# Used Salmon version:"
apptainer exec "$SALMON_CONTAINER" salmon --version

echo "# Successfully finished script salmon_quant.sh"
date