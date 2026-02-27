#!/usr/bin/env bash
#SBATCH --job-name=majiq_psi
#SBATCH --nodes 1
#SBATCH --ntasks 1
#SBATCH --cpus-per-task 16
#SBATCH --output=./logs/psi_%j.out
#SBATCH --error=./logs/psi_WR_%j.err
#SBATCH --time=12:00:00
#SBATCH --mem=50G

mkdir -p ./logs
mkdir -p ./results/psi

module load majiq/3.0

majiq-v3 psi-coverage \
	results/build_2/sg.zarr \
	results/psi/WR.psicov \
	results/sj/WR1.sj results/sj/WR2.sj results/sj/WR3.sj
	
	 
