#!/bin/bash
#SBATCH -A p31669
#SBATCH -p short
#SBATCH --job-name="iprscan"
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

bash /projects/b1020/Richard/interproscan-5.59-91.0/interproscan.sh -dp --iprlookup -appl PANTHER,Pfam -f tsv -goterms -t p -cpu 50 -i /projects/b1020/Richard/other_data/orthofinder/data/Chionea_alexandriana.fa -b chionea_iprscan

# bash /projects/b1020/Richard/interproscan-5.59-91.0/interproscan.sh -dp -appl PANTHER,Pfam -f tsv -goterms -t p -cpu 50 -i /projects/b1020/Richard/other_data/orthofinder/data/Chironomus_riparius.fa -b riparius_iprscan

# bash /projects/b1020/Richard/interproscan-5.59-91.0/interproscan.sh -dp -appl PANTHER,Pfam -f tsv -goterms -t p -cpu 50 -i /projects/b1020/Richard/other_data/orthofinder/data/Chironomus_tentans.fa -b tentans_iprscan

# bash /projects/b1020/Richard/interproscan-5.59-91.0/interproscan.sh -dp -appl PANTHER,Pfam -f tsv -goterms -t p -cpu 50 -i /projects/b1020/Richard/other_data/orthofinder/data/Nephrotoma_appendiculata.fa -b appendiculata_iprscan

# bash /projects/b1020/Richard/interproscan-5.59-91.0/interproscan.sh -dp -appl PANTHER,Pfam -f tsv -goterms -t p -cpu 50 -i /projects/b1020/Richard/other_data/orthofinder/data/Nephrotoma_flavescens.fa -b nepflav_iprscan

# bash /projects/b1020/Richard/interproscan-5.59-91.0/interproscan.sh -dp -appl PANTHER,Pfam -f tsv -goterms -t p -cpu 50 -i /projects/b1020/Richard/other_data/orthofinder/data/Parochlus_steinenii.fa -b pstei_iprscan
