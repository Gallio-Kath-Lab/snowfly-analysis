from Bio import SeqIO
import pandas as pd
import os 

def create_directory(outputDir):
    CHECK_FOLDER = os.path.isdir(outputDir)
    if not CHECK_FOLDER:
        os.makedirs(outputDir)
        print("Created folder: ", outputDir)

fname = 'belgica_exclusive'
directory_name = fname + '/'
input_fasta = "../CryoProtect/Chionea_alexandriana.nostopx.fa"
input_fasta2 = "../CryoProtect/Belgica_antarctica.nostopx.fa"

create_directory(directory_name)

# parse sequence fasta file
names = [seq_record.id for seq_record in SeqIO.parse(input_fasta, "fasta")]
seqs = [str(seq_record.seq) for seq_record in SeqIO.parse(input_fasta, "fasta")]
namesake = dict(zip(names, seqs))

names = [seq_record.id.replace(':', '_') for seq_record in SeqIO.parse(input_fasta2, "fasta")]
seqs = [str(seq_record.seq) for seq_record in SeqIO.parse(input_fasta2, "fasta")]
namesake2 = dict(zip(names, seqs))


df = pd.read_csv(fname+'.csv')
# genes1, genes2 = list(df.genes1), list(df.genes2)
genes1, genes2 = list(df.genes), list(df.genes)
# orthogroups = list(df['#FamilyID'])
orthogroups = list(df['HOG'])
for k in range(len((genes1))):
	try:
		g1 = genes1[k]
		g1list = g1.replace(" ", "").split(',')
	except:
		g1list = []
	try:
		g2 = genes2[k].replace(':', "_")
		g2list = g2.replace(" ", "").split(',')
	except:
		g2list = []
	og = directory_name + orthogroups[k]
	with open(og+'.fasta', 'w') as f:
		# for gg in g1list:
		# 	f.write(f'>'+gg+'\n'+namesake[gg]+'\n')  
		for gg in g2list:
			f.write(f'>'+gg+'\n'+namesake2[gg]+'\n')  


