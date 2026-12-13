#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=2
#SBATCH --mem=8G
#SBATCH --time=01:00:00
#SBATCH --output=slurm_logs/slurm-multiqc-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Summarize FastQC reports with MultiQC
#
# Usage:
# sbatch scripts/multiqc.sh <input dir> <output dir>

indir="$1"
outdir="$2"

if [[ ! -d "$indir" ]]; then
    echo "ERROR: Input directory not found: $indir"
    exit 1
fi

MULTIQC_CONTAINER=oras://community.wave.seqera.io/library/multiqc:1.35--562c547b518ebe20

echo "# Starting script multiqc.sh"
date
echo "# Input directory: $indir"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

apptainer exec "$MULTIQC_CONTAINER" multiqc \
    "$indir" \
    --outdir "$outdir"

echo
echo "# Successfully finished script multiqc.sh"
date