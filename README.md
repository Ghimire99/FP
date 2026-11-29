# Final Project : Differential gene expression analysis of poultry RNA-seq data to identify genes affected by dietary treatment.

## Project Overview

This project aims to identify genes that are differentially expressed in broiler chickens fed an antibiotic growth promoter compared with chickens fed a control diet.

The project uses the publicly available RNA-seq dataset GSE135272, which contains paired-end RNA-seq data generated from ileum tissue collected from broiler chickens receiving either a control diet or a diet supplemented with avilamycin.

## Objectives

The main objectives of this project are:

- Download and organize RNA-seq data from GSE135272.
- Assess sequencing quality using FastQC and MultiQC.
- Trim adapters and low-quality bases from sequencing reads.
- Align RNA-seq reads to the current chicken reference genome.
- Generate gene-level count data.
- Perform differential gene expression analysis using DESeq2.
- Identify genes that are significantly upregulated or downregulated in response to avilamycin treatment.
- Visualize results using PCA plots, heatmaps, and volcano plots.
- Summarize the workflow and findings in a reproducible Quarto report.

## Dataset

- GEO Accession: GSE135272
- Organism: Gallus gallus (chicken)
- Tissue: Ileum
- Experimental groups:
  - Control diet
  - Avilamycin-supplemented diet
- Data type: Paired-end Illumina RNA-seq

## Repository Structure

```text
data/       Raw data and metadata
scripts/    Bash scripts used in the workflow
results/    Output generated during analysis
doc/        Proposal, progress reports and documentation