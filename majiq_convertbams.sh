#!/usr/bin/env bash
#SBATCH --job-name=majiq_convert
#SBATCH --nodes 1
#SBATCH --ntasks 1
#SBATCH --cpus-per-task 16
#SBATCH --output=./logs/convert_%j.out
#SBATCH --error=./logs/convert_WG4_%j.err
#SBATCH --time=12:00:00
#SBATCH --mem=50G


module load majiq/3.0
mkdir -p results/sj

majiq-v3 sj /data/NGD/2026_Elise_Organoid/snakemake_out/MAJIQ/majiq/LINKS/Organoid_cDNA_WG4_6_15w_20251219_1200_3G_PBG55410_9a6cba2f_human_mapped.sorted.bam ./sg.zarr results/sj/WG4.sj














