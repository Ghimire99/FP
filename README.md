# Final Project: Differential Gene Expression Analysis of Poultry RNA-Seq Data

## Project Overview

This project aims to identify genes that are differentially expressed in broiler chickens fed an antibiotic growth promoter (avilamycin) compared with chickens fed a control diet.

The project uses the publicly available RNA-seq dataset **GSE135272**, which contains paired-end RNA-seq data generated from ileum tissue collected from broiler chickens receiving either a control diet or a diet supplemented with avilamycin.

## Objectives

- Download and organize RNA-seq data from GSE135272.
- Assess sequencing quality using FastQC and MultiQC.
- Trim adapters and low-quality bases from sequencing reads.
- Align RNA-seq reads to the chicken reference genome (*Gallus gallus*) and quantify transcript/gene abundance.
- Perform differential gene expression analysis using DESeq2.
- Identify genes significantly upregulated or downregulated in response to avilamycin treatment.
- Visualize results using PCA plots, sample distance heatmaps, and volcano plots.
- Summarize the workflow and findings in reproducible Quarto reports.

## Dataset

- **GEO Accession:** GSE135272
- **Organism:** *Gallus gallus* (chicken)
- **Tissue:** Ileum
- **Experimental Groups:** Control diet vs. Avilamycin-supplemented diet
- **Data Type:** Paired-end Illumina RNA-seq

## Repository Structure

```text
├── README.md
├── .gitignore
├── data/
│   └── metadata/         # Sample metadata (metadata.tsv) and SRA accession list
├── scripts/              # Slurm batch scripts for downloading, QC, trimming, alignment, and counting
├── results/              # Generated outputs (ignored in Git; recreated by running the pipeline)
├── doc/                  # Proposal, progress report, protocol, and Quarto DESeq2 reports (.qmd / .html)
└── slurm_logs/           # Slurm job output and error logs
```

## Workflow & Usage

All batch scripts in `scripts/` use relative paths and should be submitted from the repository root directory:

1. **Data Retrieval & Quality Control**
   - `sbatch scripts/download_data.sh` — Download SRA runs listed in `data/metadata/SRR_Acc_List.txt`
   - `sbatch scripts/sra_to_fastq.sh` — Convert SRA archives to paired-end FASTQ files
   - `sbatch scripts/fastqc.sh` and `sbatch scripts/multiqc.sh` — Assess raw read quality
   - `sbatch scripts/trim_galore.sh` — Trim adapters and low-quality bases
2. **Alignment & Quantification**
   - **STAR + featureCounts workflow:** `sbatch scripts/star_index.sh` -> `sbatch scripts/star_align.sh` -> `sbatch scripts/count_genes.sh`
   - **Salmon workflow:** `sbatch scripts/salmon_index.sh` -> `sbatch scripts/salmon_quant.sh`
3. **Differential Expression Analysis**
   - Render `doc/STAR-deseq2_analysis.qmd` and `doc/SalmonDSeq2.qmd` using Quarto (`quarto render doc/STAR-deseq2_analysis.qmd`) to reproduce the DESeq2 statistical models and figures.

## Key Deliverables

- **Workflow Protocol:** `doc/protocol.md`
- **STAR + DESeq2 Report:** `doc/STAR-deseq2_analysis.qmd` (rendered HTML: `doc/STAR-deseq2_analysis.html`)
- **Salmon + DESeq2 Report:** `doc/SalmonDSeq2.qmd`

## Generative AI Use

Generative AI tools (Gemini) were used during this project as a coding and troubleshooting assistant to:
- Debug Slurm batch scripts and Quarto rendering errors (such as relative file-path resolution and code-chunk formatting).
- Refine R code for DESeq2 data visualization (PCA, sample-to-sample distance heatmaps, and volcano plots).
- Organize repository structure, `.gitignore` rules, and project documentation for reproducibility.

All biological interpretations, pipeline execution on OSC, and final code verification were performed and validated by the author.