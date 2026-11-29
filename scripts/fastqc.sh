#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --output=slurm-fastqc-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Run FastQC on all paired-end RNA-seq FASTQ files

module load fastqc/0.12.1

# Output directory
outdir="results/fastqc"

# Initial logging
echo "# Starting script fastqc.sh"
date
echo "# Output directory: $outdir"
echo

# Create output directory
mkdir -p "$outdir"

# Run FastQC
fastqc \
    data/raw/*.fastq.gz \
    --outdir "$outdir"

# Final logging
echo
echo "# Used FastQC version:"
fastqc --version
echo "# Successfully finished script fastqc.sh"
date