# RNA-seq Differential Gene Expression Analysis of Broiler Chickens

- Author: Biswash Ghimire
- Date created: <date>
- Date last modified: <date>
- OSC working directory: /fs/ess/PAS3493/people/ghimire75/FP
- Dataset: GSE135272

## Step 1: Download RNA-seq data

Download one SRA accession per Slurm job.

```bash
for SRR in $(cat data/metadata/SRR_Acc_List.txt)
do
    sbatch scripts/download_data.sh \
        "$SRR" \
        data/raw
done
```

## Step 2: Convert SRA files to FASTQ files

Convert one SRA file per Slurm job.

```bash
for SRR in $(cat data/metadata/SRR_Acc_List.txt)
do
    sbatch scripts/sra_to_fastq.sh \
        data/raw/${SRR}/${SRR}.sra \
        data/raw
done
```

## Step 3: Quality control with FastQC

Run FastQC on one paired-end sample per job.

```bash
for SRR in $(cat data/metadata/SRR_Acc_List.txt)
do
    sbatch scripts/fastqc.sh \
        data/raw/${SRR}_1.fastq.gz \
        data/raw/${SRR}_2.fastq.gz \
        results/fastqc
done
```

## Step 4: Summarize quality reports with MultiQC

Generate a single MultiQC report.

```bash
sbatch scripts/multiqc.sh \
    results/fastqc \
    results/multiqc
```

## Step 5: Read trimming with TrimGalore

Trim one paired-end sample per job.

```bash
for SRR in $(cat data/metadata/SRR_Acc_List.txt)
do
    sbatch scripts/trim_galore.sh \
        data/raw/${SRR}_1.fastq.gz \
        data/raw/${SRR}_2.fastq.gz \
        results/trim_galore
done
```

## Step 6: Alignment with STAR

Align one sample at a time to the chicken reference genome.

```bash
for SRR in $(cat data/metadata/SRR_Acc_List.txt)
do
    sbatch scripts/star_align.sh \
        results/trim_galore/${SRR}_1_val_1.fq.gz \
        results/trim_galore/${SRR}_2_val_2.fq.gz \
        reference/star_index \
        results/alignment
done
```

## Step 7: Transcript quantification with Salmon

Quantify one sample at a time.

```bash
for SRR in $(cat data/metadata/SRR_Acc_List.txt)
do
    sbatch scripts/salmon_quant.sh \
        results/trim_galore/${SRR}_1_val_1.fq.gz \
        results/trim_galore/${SRR}_2_val_2.fq.gz \
        reference/salmon_index \
        results/salmon
done
```

## Step 8: Generate gene-level counts

Generate count data from aligned reads.

```bash
for BAM in results/alignment/*.bam
do
    sbatch scripts/count_genes.sh \
        "$BAM" \
        reference/genes.gtf \
        results/counts
done
```

## Step 9: Differential gene expression analysis

Perform differential gene expression analysis in R using DESeq2.

## Step 10: Visualization

Generate PCA plots, heatmaps, and volcano plots.

## Step 11: Final report

Create a Quarto report describing the workflow, results, and conclusions.