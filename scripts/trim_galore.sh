#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --mem=16G
#SBATCH --time=04:00:00
#SBATCH --output=slurm_logs/slurm-trimgalore-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Trim adapters and low-quality bases from one paired-end sample
#
# Usage:
# sbatch scripts/trim_galore.sh <R1 FASTQ> <R2 FASTQ> <output dir>

# Container
TRIMGALORE_CONTAINER=oras://community.wave.seqera.io/library/trim-galore:2.3.0--a56e49e832976df4

echo "# Starting script trim_galore.sh"
date

# Check that all three arguments are provided
if [[ "$#" -ne 3 ]]; then
    echo "Error: Incorrect number of arguments."
    echo "Usage: sbatch scripts/trim_galore.sh <R1 FASTQ> <R2 FASTQ> <output dir>"
    exit 1
fi

read1="$1"
read2="$2"
outdir="$3"

echo "# Read 1: $read1"
echo "# Read 2: $read2"
echo "# Output directory: $outdir"
echo

# Check that input FASTQ files exist
if [[ ! -f "$read1" ]]; then
    echo "Error: R1 file not found: $read1"
    exit 1
fi

if [[ ! -f "$read2" ]]; then
    echo "Error: R2 file not found: $read2"
    exit 1
fi

# Create output directory if it does not exist
mkdir -p "$outdir"

echo "# Running Trim Galore..."
echo

# Run Trim Galore using the Apptainer container
apptainer exec "$TRIMGALORE_CONTAINER" trim_galore \
    --paired \
    --cores "${SLURM_CPUS_PER_TASK:-8}" \
    --fastqc \
    --output_dir "$outdir" \
    "$read1" \
    "$read2"

# Final logging
echo
echo "# Trim Galore version:"
apptainer exec "$TRIMGALORE_CONTAINER" trim_galore --version

echo
echo "# Successfully finished script trim_galore.sh"
date