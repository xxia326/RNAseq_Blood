#!/bin/bash
#SBATCH --job-name=fastqc_missing
#SBATCH --account=class-467713-ws-2026
#SBATCH --partition=pibu_el8
#SBATCH --cpus-per-task=1
#SBATCH --mem=1000M
#SBATCH --time=00:30:00
#SBATCH --output=results/fastqc/missing_%j.out
#SBATCH --error=results/fastqc/missing_%j.err

# Load FastQC
module load FastQC/0.11.9-Java-11

# Project directory
cd /data/users/xxia/RNAseq_Blood

# Input directory
INPUT_DIR=/data/courses/rnaseq_course/toxoplasma_de/reads_Blood

# Run FastQC on the two missing files
fastqc \
    --threads 1 \
    --outdir results/fastqc \
    "$INPUT_DIR/SRR7821973_1.fastq.gz" \
    "$INPUT_DIR/SRR7821973_2.fastq.gz"
