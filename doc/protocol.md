# Protocol

## Project

Differential gene expression analysis of RNA-seq data from broiler chickens fed either a control diet or an avilamycin-supplemented diet.

Dataset: GSE135272

---

## Step 1: Download RNA-seq data

Download RNA-seq data from NCBI SRA using the SRA Toolkit.

```bash
sbatch scripts/download_data.sh
```

Example commands used:

```bash
module load sratoolkit/3.0.2

prefetch SRR9886586
```

---

## Step 2: Convert SRA files to FASTQ files

Convert downloaded SRA files into paired-end FASTQ files.

```bash
sbatch scripts/sra_to_fastq.sh
```

Example command:

```bash
fasterq-dump \
    --split-files \
    data/raw/SRR9886586/SRR9886586.sra
```

---

## Step 3: Quality control with FastQC

Assess sequencing quality of raw FASTQ files.

```bash
sbatch scripts/fastqc.sh
```

Example command:

```bash
fastqc \
    data/raw/*.fastq.gz \
    --outdir resu*ts/fastqc
```

---

## Step 4: Summarize FastQC reports with MultiQC
*Combine all FastQC reports into a single summary report.

```bash
sbatch scripts/multiqc.sh
```

This step is not yet completed.

---

## Step 5: Trim adapters and low-quality bases

Trim adapters and low-quality bases using TrimGalore.

```bash
sbatch scripts/trim_galore.sh
```
This step is not yet completed.

---

## Step 6: Align reads to the chicken reference genome

Align RNA-seq reads to the Gallus gallus reference genome.

```bash
sbatch scripts/align.sh
```

This step is not yet completed.

---

## Step 7: Generate gene count data

Generate gene-level count data from aligned reads.

```bash
sbatch scripts/count_genes.sh
```

This step is not yet completed.

---

## Step 8: Differential gene expression analysis

Import gene count data into R and perform differential gene expression analysis using DESeq2.

This step is not yet completed.

---
## Step 9: Data visualization

Create figures to visualize differential gene expression results.

Planned visualizations:

- PCA plots
- Heatmaps
- Volcano plots

This step is not yet completed.

---

## Step 10: Quarto report

Create a Quarto report describing the workflow, results and conclusions.

This step is not yet completed.