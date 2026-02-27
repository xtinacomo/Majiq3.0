#!/usr/bin/env bash
#SBATCH --job-name=majiq_dpsi
#SBATCH --nodes 1
#SBATCH --ntasks 1
#SBATCH --cpus-per-task 16
#SBATCH --output=./logs/dpsi_%j.out
#SBATCH --error=./logs/dpsi_4_%j.err
#SBATCH --time=12:00:00

module load majiq/3.0

mkdir -p results/dpsi 

majiq-v3 deltapsi \
	--splicegraph results/build_2/sg.zarr \
	--output-voila results/dpsi/GG_RRrelative.dpsicov \
	--output-tsv results/dpsi/GG_RRrelative.tsv \
	-psi1 results/psi/RR.psicov \
	-psi2 results/psi/GG.psicov \
	--overwrite
