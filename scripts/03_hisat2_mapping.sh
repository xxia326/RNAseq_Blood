#!/bin/bash
# ============================================================
# Script: 03_hisat2_mapping.sh
# Purpose: Align paired-end RNA-seq reads to the mouse genome.
# Input: Raw paired-end FASTQ files and HISAT2 index.
# Output: Coordinate-sorted and indexed BAM files.
# Tool: HISAT2 and Samtools
# Library strandedness: RF
# ============================================================
#SBATCH --job-name=hisat2_map
#SBATCH --account=class-467713-ws-2026
#SBATCH --array=2-16%3
#SBATCH --cpus-per-task=4
#SBATCH --mem=25000M
#SBATCH --partition=pibu_el8
#SBATCH --time=04:00:00
#SBATCH --output=logs/mapping_%A_%a.out
#SBATCH --error=logs/mapping_%A_%a.err

set -euo pipefail
# Set the project working directory
cd /data/users/xxia/RNAseq_Blood

# SLURM_ARRAY_TASK_ID determines which sample is processed
# Read the sample information from metadata/samples.tsv
read -r SAMPLE GENOTYPE INFECTION GROUP READ1 READ2 < <(
    awk -F '\t' -v n="${SLURM_ARRAY_TASK_ID}" \
    'NR==n {print $1, $2, $3, $4, $5, $6}' metadata/samples.tsv
)

# Check whether sample information was successfully retrieved
if [[ -z "${SAMPLE:-}" ]]; then
    echo "ERROR: Could not read sample for task ${SLURM_ARRAY_TASK_ID}"
    exit 1
fi

# Check whether both paired-end FASTQ files exist
if [[ ! -s "$READ1" || ! -s "$READ2" ]]; then
    echo "ERROR: FASTQ file missing for ${SAMPLE}"
    exit 1
fi

INDEX="reference/index/GRCm39"
OUT="results/alignment/${SAMPLE}.sorted.bam"
LOG="logs/${SAMPLE}.hisat2.log"

# Create output directories if they do not already exist
mkdir -p results/alignment logs

echo "Processing sample: ${SAMPLE}"
echo "Group: ${GROUP}"

# HISAT2 mapping piped directly into Samtools sorting.
# This avoids storing large intermediate SAM files.

# Align paired-end reads using the RF strandedness setting
# Save HISAT2 alignment statistics to the sample-specific log file
apptainer exec --bind /data/ \
/containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif \
hisat2 -p 3 \
-x "$INDEX" \
-1 "$READ1" \
-2 "$READ2" \
--rna-strandness RF \
2> "$LOG" \
| apptainer exec --bind /data/ \
/containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif \
samtools sort -@ 1 -m 4G -o "$OUT" -
# Convert the alignment output to coordinate-sorted BAM format.
# Pipe directly from HISAT2 to avoid storing intermediate SAM files.

# Index the sorted BAM file
apptainer exec --bind /data/ \
/containers/apptainer/hisat2_samtools_408dfd02f175cd88.sif \
samtools index "$OUT"
# Create an index for the sorted BAM file.

echo "Finished: ${SAMPLE}"

