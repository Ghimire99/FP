#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=8
#SBATCH --mem=32G
#SBATCH --time=02:00:00
#SBATCH --output=slurm_logs/slurm-counts-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Generate gene counts using featureCounts
#
# Usage:
# sbatch scripts/count_genes.sh <BAM file> <annotation GTF> <output dir>

FEATURECOUNTS_CONTAINER=oras://community.wave.seqera.io/library/subread:2.1.1--c52989055ec8e8a7

bam="$1"
gtf="$2"
outdir="$3"

# Check input files
if [[ ! -f "$bam" ]]; then
    echo "ERROR: BAM file not found: $bam"
    exit 1
fi

if [[ ! -f "$gtf" ]]; then
    echo "ERROR: GTF annotation not found: $gtf"
    exit 1
fi

echo "# Starting script count_genes.sh"
date
echo "# BAM file: $bam"
echo "# Annotation: $gtf"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

sample=$(basename "$bam")
sample=${sample%%_Aligned.sortedByCoord.out.bam}

apptainer exec "$FEATURECOUNTS_CONTAINER" featureCounts \
    -T "${SLURM_CPUS_PER_TASK:-8}" \
    -p \
    --countReadPairs \
    -t exon \
    -g gene_id \
    -a "$gtf" \
    -o "$outdir/${sample}_gene_counts.txt" \
    "$bam"

echo
echo "# Successfully finished script count_genes.sh"
date
