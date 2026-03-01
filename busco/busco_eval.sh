#!/bin/bash
#SBATCH -A p31669
#SBATCH -p short
#SBATCH --job-name="busco eval"
#SBATCH -N 1
#SBATCH --ntasks-per-node=20
#SBATCH -t 4:00:00
#SBATCH --mem=150G
#SBATCH --output=busco_eval.log

cd $SLURM_SUBMIT_DIR

module purge all
source /home/rsd3363/miniconda3/etc/profile.d/conda.sh
conda activate augusco

export NUMEXPR_MAX_THREADS=20

time busco -i Chionea_cleaned_v2.softmasked.fasta -o busco_eval_diptera2 -l diptera_odb10 -m genome -c $SLURM_NTASKS_PER_NODE -f

time busco -i Chionea_cleaned_v2.softmasked.fasta -o busco_eval_insecta2 -l insecta_odb10 -m genome -c $SLURM_NTASKS_PER_NODE -f 

