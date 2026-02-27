#!/usr/bin/env bash
#SBATCH --job-name=majiq
#SBATCH --nodes 1
#SBATCH --ntasks 1
#SBATCH --cpus-per-task 16
#SBATCH --output=./logs/majiq_%j.out
#SBATCH --error=./logs/majiq_%j.err
#SBATCH --time=12:00:00
#SBATCH --mem=200G

mkdir -p ./logs
mkdir -p ./results/build_2

module load majiq/3.0

majiq-v3 build \
	sg.zarr \
	results/build_2/sg.zarr \
	--groups-tsv experiments_build.tsv
