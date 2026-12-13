#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=08:00:00
#SBATCH --output=slurm_logs/slurm-star-index-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Build a STAR genome index from a reference genome FASTA and annotation GTF
#
# Usage:
# sbatch scripts/star_index.sh <genome FASTA> <annotation GTF> <output index dir>

genome_fasta="$1"
annotation_gtf="$2"
index_dir="$3"

# Check input files
if [[ ! -f "$genome_fasta" ]]; then
    echo "ERROR: Genome FASTA file not found: $genome_fasta"
    exit 1
fi

if [[ ! -f "$annotation_gtf" ]]; then
    echo "ERROR: Annotation GTF file not found: $annotation_gtf"
    exit 1
fi

module load star/2.7.10b

echo "# Starting STAR genome indexing"
date
echo "# Genome FASTA:     $genome_fasta"
echo "# Annotation GTF:   $annotation_gtf"
echo "# Index directory:  $index_dir"
echo

mkdir -p "$index_dir"

STAR \
    --runMode genomeGenerate \
    --runThreadN "${SLURM_CPUS_PER_TASK:-16}" \
    --genomeDir "$index_dir" \
    --genomeFastaFiles "$genome_fasta" \
    --sjdbGTFfile "$annotation_gtf"

echo
echo "# Used STAR version:"
STAR --version
echo "# STAR indexing completed"
date