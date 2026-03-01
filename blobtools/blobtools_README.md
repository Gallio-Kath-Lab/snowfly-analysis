# blobtools

Genome assembly contamination screening and scaffold filtering using [BlobTools](https://blobtoolkit.genomehubs.org/).

## Overview

Classifies assembly scaffolds by taxonomic origin using BLAST hits and read coverage, then filters the assembly to retain only Arthropoda-assigned and no-hit scaffolds (removing bacterial, fungal, and other contaminant sequences).

## Workflow (`blobtools.sh`)

1. **Create BlobTools dataset** from the HiC assembly FASTA
2. **Add BLAST hits** — taxonomic assignments via `bestsumorder` rule
3. **Add coverage** — from a sorted BAM file (note: requires `.csi` index, not `.bai`; use `samtools index -bc`)
4. **Add BUSCO results** — completeness context per scaffold
5. **Remote view** — interactive visualization via `blobtools view --remote`
6. **Filter scaffolds** — extract scaffold IDs where phylum is `Arthropoda` or `no-hit`, then subset the soft-masked FASTA with `seqtk subseq`

## Output

- `snowfly_blobtools.csv` — raw BlobTools table (GC, length, coverage, taxonomic assignment per scaffold)
- `keep2.txt` — list of retained scaffold IDs
- `Chionea_cleaned_v2.softmasked.fasta` — filtered, repeat-soft-masked assembly used in downstream annotation

## Key Files

- `snowfly/snowfly_blobtools.csv` — BlobTools results for 635 scaffolds; major scaffolds are Arthropoda (~28 Gbp total); contaminants include Pseudomonadota, Microsporidia, Chordata, and Streptophyta scaffolds

## Dependencies

- `blobtools` (btk_env conda environment)
- `samtools`, `seqtk`
- BLAST output and NCBI taxdump (not included)
