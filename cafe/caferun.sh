#!/bin/bash
#SBATCH -A p31669
#SBATCH -p short
#SBATCH --job-name="cafe"
#SBATCH -N 1
#SBATCH --ntasks-per-node=40
#SBATCH -t 4:00:00
#SBATCH --mem=180G

cd $SLURM_SUBMIT_DIR

module purge all

source /home/rsd3363/miniconda3/etc/profile.d/conda.sh
conda activate funcanno

# cafe5 -i hog_gene_counts_filtered.tsv -t SpeciesTree_rooted_ultra.txt -o results --cores $SLURM_NTASKS_PER_NODE

cafe5 -i hog_gene_counts_filtered.tsv -t SpeciesTree_rooted_ultra.txt -o results_leftover_p --cores $SLURM_NTASKS_PER_NODE --fixed_lambda=0.25978280532503

# cafe5 -i hog_gene_counts_filtered3.tsv -t SpeciesTree_rooted_ultra.txt -o results_leftover_p --fixed_lambda=0.25978280532503


cafe5 -i hog_gene_counts_filtered3.tsv -t SpeciesTree_rooted_ultra.txt -l 0.25978280532503 -p -o results_leftover_p 
