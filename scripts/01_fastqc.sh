#!/bin/bash
# ============================================================
# Script: 01_fastqc.sh
# Purpose: Perform quality control on raw RNA-seq FASTQ files.
# Input: Paired-end FASTQ files for blood samples.
# Output: FastQC HTML and ZIP reports.
# Tool: FastQC 0.11.9
# ============================================================
#SBATCH --job-name=fastqc_blood
#SBATCH --account=class-467713-ws-2026
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=1
#SBATCH --mem=1000M
#SBATCH --time=01:00:00
#SBATCH --output=results/fastqc/fastqc_%j.out
#SBATCH --error=results/fastqc/fastqc_%j.err

# Load FastQC
module load FastQC/0.11.9-Java-11

# Project directory
cd /data/users/xxia/RNAseq_Blood

# Input directory
# Define the directory containing raw sequencing reads
INPUT_DIR=/data/courses/rnaseq_course/toxoplasma_de/reads_Blood

# Output directory
# Define the directory for FastQC reports
OUTPUT_DIR=results/fastqc

mkdir -p "$OUTPUT_DIR"

# Run FastQC on all paired-end FASTQ files
fastqc \
    --threads 1 \
    --outdir "$OUTPUT_DIR" \
    "$INPUT_DIR"/*.fastq.gz


