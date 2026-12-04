#!/bin/bash
# ============================================================
# Script: 02_hisat2_index.sh
# Purpose: Build a HISAT2 index for the mouse reference genome.
# Input: Mus musculus GRCm39 primary assembly FASTA.
# Output: HISAT2 index files in reference/index/.
# Tool: HISAT2
# ============================================================
#SBATCH --job-name=hisat2_index
#SBATCH --account=class-467713-ws-2026
#SBATCH --cpus-per-task=1
#SBATCH --mem=8000M
#SBATCH --partition=pibu_el8
#SBATCH --time=03:00:00
#SBATCH --output=logs/hisat2_index_%j.out
#SBATCH --error=logs/hisat2_index_%j.err

cd /data/users/xxia/RNAseq_Blood

apptainer exec --bind /data/ \
/containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif \
# Build the HISAT2 index using the reference genome
hisat2-build -p 1 \
reference/Mus_musculus.GRCm39.dna.primary_assembly.fa \
reference/index/GRCm39

