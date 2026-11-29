#!/bin/bash
#SBATCH --account=PAS3493
#SBATCH --output=slurm-download-%j.out
#SBATCH --mail-type=FAIL

set -euo pipefail

# Download RNA-seq data from NCBI SRA

module load sratoolkit/3.0.2

# Initial logging
echo "# Starting script download_data.sh"
date
echo

while read SRR
do
    echo "# Downloading ${SRR}"

    prefetch \
        --output-directory data/raw \
        "${SRR}"

done < data/metadata/SRR_Acc_List.txt

echo
echo "# Successfully finished script download_data.sh"
date