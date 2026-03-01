# cafe

Gene family expansion and contraction analysis using [CAFE5](https://github.com/hahnlab/CAFE5), focused on identifying lineage-specific gene family size changes in cold-tolerant dipterans.

## Overview

Starting from OrthoFinder hierarchical orthogroup (HOG) counts, this pipeline runs CAFE5 with a fixed lambda and then processes the results to identify significantly expanded or contracted gene families (p < 0.05) in individual species or species pairs, with a focus on *Chionea alexandriana* and *Belgica antarctica*.

## Scripts

### Setup
**`orthofinder_to_cafe.R`** — Converts OrthoFinder `N0.tsv` to CAFE-formatted gene count tables. Converts the species tree to ultrametric using `chronos()`, filters out HOGs with >100 genes in any species (likely alignment artifacts) and HOGs present in only one species. Outputs `hog_gene_counts.tsv` (all HOGs) and `hog_gene_counts_filtered.tsv` (filtered, for CAFE input).

**`caferun.sh`** — SLURM job to run CAFE5. Uses a fixed lambda (0.25978) estimated from a prior run. Two models are run: base model and a model with `-p` (rate variation).

### Output Processing (`processing/`)
- **`cafe_output_processing.ipynb`** — Extracts single-species significant expansions/contractions (species-exclusive signal only)
- **`cafe_output_processing_two.ipynb`** — Extracts families significant in both *Chionea* and *Belgica* simultaneously
- **`cafe_output_processing_contracted.ipynb`** — Contracted family extraction with Anopheles gene names for ancestral context
- **`statistics_all.ipynb`** — Summary statistics across all species and pairwise combinations
- **`hog_stats.ipynb`** — HOG size distribution exploration
- **`test2.ipynb`** — Scratch notebook for contraction analysis

### Annotation (`cafe_expansions/`)
- **`information_adder.ipynb`** — Annotates single-species expansion/contraction CSVs with SwissProt descriptions, GO terms, InterPro/Pfam domains, expression values, and AFP overlap
- **`information_adder2.ipynb`** — Two-species (Chionea + Belgica) version of the above
- **`information_adder3.ipynb`** — Contraction annotation using Anopheles genes as reference
- **`add_numbers.ipynb`** — Appends raw HOG gene counts to annotated expansion CSVs
- **`extract_orthogroups.py`** — Extracts protein sequences for genes in significant orthogroups into per-HOG FASTA files

## Key Result Files

| File | Description |
|------|-------------|
| `results_p/Base_clade_results.txt` | Genome-wide expansion/contraction counts per lineage |
| `processing/chionea_only_05_expansions.csv` | 24 HOGs expanded exclusively in *Chionea* |
| `processing/belgica_only_05_expansions.csv` | 22 HOGs expanded exclusively in *Belgica* |
| `processing/chionea_belgica_or_only_05_expansions.csv` | 7 HOGs expanded in both cold-tolerant species |
| `processing/chionea_belgica_or_only_05_contractions.csv` | 3 HOGs contracted in both (incl. histone H1, sulfotransferase) |
| `cafe_expansions/*_plus.csv` | Annotated versions with GO terms, domains, AFP overlap |

## Dependencies

- R: `ape`, `data.table`, `rstudioapi`
- Python: `pandas`, `numpy`, `goatools`, `BioPython`
- CAFE5 (funcanno conda environment)
- Upstream inputs: OrthoFinder `N0.tsv`, InterProScan TSVs, SwissProt BLAST results, GO term CSVs
