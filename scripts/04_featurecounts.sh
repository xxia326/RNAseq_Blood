#!/bin/bash
# ============================================================
# Script: 04_featurecounts.sh
# Project: RNA-seq analysis of blood samples
# Purpose: Count RNA-seq fragments assigned to annotated genes.
# Input:
#   - Coordinate-sorted BAM files from HISAT2
#   - Ensembl GRCm39 Release 116 GTF annotation
# Output:
#   - results/counts/gene_counts.txt
#   - results/counts/gene_counts.txt.summary
# Tool: FeatureCounts (Subread 2.0.6)
# ============================================================
#SBATCH --job-name=featurecounts
#SBATCH --account=class-467713-ws-2026
#SBATCH --cpus-per-task=4
#SBATCH --mem=1000M
#SBATCH --partition=pibu_el8
#SBATCH --time=06:00:00
#SBATCH --output=logs/featurecounts_%j.out
#SBATCH --error=logs/featurecounts_%j.err

# Stop execution if an error occurs or an undefined variable is used
set -euo pipefail

# Set the project working directory
cd /data/users/xxia/RNAseq_Blood
# Define the Ensembl gene annotation file
# Input annotation file
GTF="reference/Mus_musculus.GRCm39.116.gtf"
# Collect all coordinate-sorted BAM files from the alignment directory
# Collect all sorted BAM files
BAM_FILES=(results/alignment/*.sorted.bam)

# Check input files
# Check that the GTF annotation file exists
# Verify that all 15 expected BAM files are available
if [[ ! -s "$GTF" ]]; then
    echo "ERROR: GTF file not found: $GTF"
    exit 1
fi

if [[ ${#BAM_FILES[@]} -ne 15 ]]; then
    echo "ERROR: Expected 15 BAM files, found ${#BAM_FILES[@]}"
    exit 1
fi
# Create output directories if they do not already exist
mkdir -p results/counts logs

echo "Starting FeatureCounts"
echo "Number of BAM files: ${#BAM_FILES[@]}"
# Count paired-end RNA-seq fragments assigned to annotated genes.
# Use reverse-stranded counting and summarize counts by gene ID.
apptainer exec --bind /data/ \
    /containers/apptainer/subread_2.0.6.sif \
    featureCounts \
    -T 4 \
    -p \
    --countReadPairs \
    -s 2 \
    -t exon \
    -g gene_id \
    -a "$GTF" \
    -o results/counts/gene_counts.txt \
    "${BAM_FILES[@]}"

echo "FeatureCounts finished successfully"

