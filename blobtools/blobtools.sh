# blobtools 
conda activate btk_env

blobtools create --fasta /projects/b1020/Richard/snowfly/data/Chionea.hifiasm.batch2.15x.v210311.-l3-s0.5.asm.p_ctg_HiC.fasta snowfly

blobtools add --hits blast/blast.out --taxrule bestsumorder --taxdump taxdump snowfly

blobtools add --cov /projects/b1020/Richard/snowfly/align/snowfly_sorted.bam snowfly
# need to have a .csi index not a .bai index, to do that
# samtools index -bc snowfly_sorted.bam

blobtools add --busco /projects/b1020/Richard/snowfly/data/busco_eval_insecta2/run_insecta_odb10/full_table.tsv snowfly_cleaned


blobtools view --remote snowfly_cleaned
# follow instructions




# csv has a lot of double quotes in it for whatever reason
sed 's/"//g' snowfly_blobtools.csv > snowfly_blobtools.fixed.csv

awk -F ',' '{if ($5=="Arthropoda" || $5=="no-hit") print $10}' snowfly_blobtools.fixed.csv > keep2.txt

conda activate funcanno

seqtk subseq /projects/b1020/Richard/snowfly/repeats/05_full_out/Chionea.hifiasm.batch2.15x.v210311.-l3-s0.5.asm.p_ctg_HiC.softmasked.fasta keep2.txt | fold -b80 > Chionea_cleaned_v2.softmasked.fasta







# DEPRECATED

# if you have singleline fasta 
grep -f keep.txt -w -A1 --no-group-separator Chionea.hifiasm.batch2.15x.v210311.-l3-s0.5.asm.p_ctg_HiC.singleline.fasta | fold -b80 > Chionea_cleaned.fasta
# i chose 80 to fold simply because that's what we had




# for the repeatmasked file
# unfurl into singleline
awk '/^>/ {printf("\n%s\n",$0);next; } { printf("%s",$0);}  END {printf("\n");}' < /projects/b1020/Richard/snowfly/repeats/05_full_out/Chionea.hifiasm.batch2.15x.v210311.-l3-s0.5.asm.p_ctg_HiC.softmasked.fasta > temp.fasta

grep -f keep.txt -w -A1 --no-group-separator temp.fasta | fold -b80 > Chionea_cleaned.softmasked.fasta

rm temp.fasta
