# RNAseq_Blood

## Project Overview

This project analyzes bulk RNA-seq data from mouse blood samples.
The aim is to identify differentially expressed genes and biological
processes associated with the experimental conditions.

## Dataset

- Organism: Mus musculus (mouse)
- Tissue: Blood
- Data type: Bulk RNA sequencing
- Data source: Course-provided dataset

## Analysis Workflow

1. Quality control using FastQC
2. Read alignment using HISAT2
3. BAM processing using Samtools
4. Gene-level read counting using FeatureCounts
5. Exploratory data analysis using DESeq2
6. Differential expression analysis
7. Gene Ontology enrichment analysis

## Repository Structure

- scripts/: Analysis scripts
- reference/: Reference genome and annotation files
- results/: Analysis results (not tracked by Git)
- report/: Final project report

## Reproducibility

The scripts, software versions, parameters and analysis steps
will be documented as the project progresses.

## Author

xxia326
