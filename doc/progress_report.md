# Progress Report

## Overview of Scripts

### download_data.sh

This script downloads RNA-seq data from NCBI SRA using the SRA Toolkit. The script reads SRR accession numbers from a text file and downloads the corresponding sequencing runs into the project directory.

### sra_to_fastq.sh

This script converts downloaded SRA files into paired-end FASTQ files using fasterq-dump. The resulting FASTQ files will be used for quality control and downstream RNA-seq analysis.

### fastqc.sh

This script performs quality assessment of the RNA-seq reads using FastQC. The script generates HTML reports that can be used to evaluate sequence quality, adapter contamination, sequence duplication levels and other quality metrics.

### multiqc.sh

This script will combine the individual FastQC reports into a single MultiQC report, allowing quality metrics to be compared across all samples.

### trim_galore.sh

This script will trim adapter sequences and remove low-quality bases from the RNA-seq reads before alignment.

### align_star.sh

This script will align the cleaned RNA-seq reads to the chicken reference genome using STAR.

### salmon_quant.sh

This script will quantify transcript abundance using Salmon and generate expression estimates for downstream analysis.

### count_genes.sh

This script will generate gene-level count data from aligned reads and expression estimates.

### differential_expression.qmd

This Quarto document will import the gene count data into R and perform differential gene expression analysis using DESeq2. It will also generate figures and summarize the results.

---

## Current Progress

- Created the project repository and directory structure.
- Completed the project proposal.
- Selected GEO dataset GSE135272 for analysis.
- Downloaded metadata files and SRR accession information.
- Downloaded RNA-seq data using the SRA Toolkit.
- Developed scripts for downloading data, converting SRA files to FASTQ files and performing FastQC analysis.
- Successfully tested data download and FASTQ conversion on selected samples.
- Created a draft protocol for the project.
- Started quality-control analysis using FastQC.

### Current Challenges

While converting SRA files to FASTQ files, I encountered a problem where the conversion job exceeded the allocated runtime and terminated before completion. As a result, some FASTQ files were not completely generated or compressed, which caused FastQC to report errors indicating incomplete or corrupted FASTQ files.


---

## To-Do List

### High Priority

- Complete FASTQ conversion for all selected samples.
- Resolve timeout issues encountered during SRA-to-FASTQ conversion.
- Verify that all generated FASTQ files are complete and valid.
- Run FastQC on all samples.
- Generate a MultiQC report.

### Data Processing

- Trim adapters and low-quality bases using TrimGalore.
- Download the latest chicken reference genome and annotation files.
- Build reference indexes for STAR and Salmon.
- Align reads using STAR.
- Quantify transcript abundance using Salmon.
- Generate gene-level count data.

### Data Analysis

- Import count data into R.
- Perform differential gene expression analysis using DESeq2.
- Identify genes that are significantly upregulated or downregulated between treatment and control groups.
- Interpret the biological significance of differentially expressed genes.

### Visualization and Reporting

- Generate PCA plots.
- Generate heatmaps.
- Generate volcano plots.
- Create the final Quarto report.

---

## Response to Proposal Feedback

As discussed during the proposal meeting, I plan to use the most recent chicken reference genome and corresponding annotation files available for alignment and downstream analysis. Using the latest genome assembly should improve alignment accuracy and gene annotation compared with older genome versions.

I also refined my planned workflow and intend to use both STAR and Salmon. STAR will be used for genome alignment, while Salmon will be used for transcript quantification. This will allow me to gain experience with two commonly used RNA-seq analysis tools and compare different approaches for measuring gene expression.

The overall goal of the project remains the same: to identify genes that are differentially expressed between treated and control birds using RNA-seq analysis.

---

## Questions and Future Considerations

One of the main challenges I am currently facing is completing the SRA-to-FASTQ conversion and compression steps before the Slurm job reaches its time limit. During testing, one of the conversion jobs timed out before completion, which resulted in incomplete FASTQ files and caused errors during quality-control analysis with FastQC.

Before proceeding with downstream analyses, I need to determine the appropriate job resources and workflow strategy to ensure that all files are successfully converted and compressed. Possible solutions include increasing the requested runtime, processing fewer samples per job or separating the conversion and compression steps into different batch jobs.

Once this issue is resolved, I will continue with FastQC, MultiQC, read trimming, alignment with STAR, transcript quantification with Salmon and differential gene expression analysis.