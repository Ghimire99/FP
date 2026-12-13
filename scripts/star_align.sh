#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --cpus-per-task=16
#SBATCH --mem=64G
#SBATCH --time=08:00:00
#SBATCH --output=slurm_logs/slurm-star-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Align one paired-end sample to the chicken reference genome using STAR
#
# Usage:
# sbatch scripts/star_align.sh <R1 FASTQ> <R2 FASTQ> <STAR index> <output dir>

read1="$1"
read2="$2"
star_index="$3"
outdir="$4"

# Check input files and index directory
if [[ ! -f "$read1" ]]; then
    echo "ERROR: Read 1 FASTQ file not found: $read1"
    exit 1
fi

if [[ ! -f "$read2" ]]; then
    echo "ERROR: Read 2 FASTQ file not found: $read2"
    exit 1
fi

if [[ ! -d "$star_index" ]]; then
    echo "ERROR: STAR index directory not found: $star_index"
    exit 1
fi

module load star/2.7.10b

echo "# Starting script star_align.sh"
date
echo "# Read 1: $read1"
echo "# Read 2: $read2"
echo "# STAR index: $star_index"
echo "# Output directory: $outdir"
echo

mkdir -p "$outdir"

# Get sample name from TrimGalore output
sample=$(basename "$read1")
sample=${sample%%_1_val_1.fq.gz}

STAR \
    --runThreadN "${SLURM_CPUS_PER_TASK:-16}" \
    --genomeDir "$star_index" \
    --readFilesIn "$read1" "$read2" \
    --readFilesCommand zcat \
    --outSAMtype BAM SortedByCoordinate \
    --outFileNamePrefix "${outdir}/${sample}_"

echo
echo "# Used STAR version:"
STAR --version
echo "# STAR alignment completed"
date