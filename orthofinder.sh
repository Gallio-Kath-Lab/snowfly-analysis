#!/bin/bash
#SBATCH -A p31669
#SBATCH -p short
#SBATCH --job-name="orthofinder"
#SBATCH -N 1
#SBATCH --ntasks-per-node=52
#SBATCH -t 4:00:00
#SBATCH --mem=180G
#SBATCH --mail-user=rsuhendra@u.northwestern.edu
#SBATCH --mail-type=BEGIN,END,FAIL

cd $SLURM_SUBMIT_DIR

module purge all

source /home/rsd3363/miniconda3/etc/profile.d/conda.sh
conda activate funcanno

orthofinder -t $SLURM_NTASKS_PER_NODE -f data -o $SLURM_SUBMIT_DIR/Orthofinder9

