#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --output=slurm-sra_to_fastq-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Convert SRA files to paired-end FASTQ files

module load sratoolkit/3.0.2

# Input directory
indir="data/raw"

# Initial logging
echo "# Starting script sra_to_fastq.sh"
date
echo "# Input directory: $indir"
echo

# Convert all SRA files
for srafile in "$indir"/SRR*/SRR*.sra
do
    echo "# Processing $srafile"

    fasterq-dump \
        --split-files \
        --outdir "$indir" \
        "$srafile"

done

# Compress FASTQ files
gzip "$indir"/*.fastq

# Final logging
echo
echo "# Successfully finished script sra_to_fastq.sh"
date