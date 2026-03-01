# rsuhendra-snowfly_scripts

Bioinformatics scripts and analysis pipelines for the *Chionea alexandriana* (snowfly) genome project and comparative genomics of cold-tolerant dipterans. This repository covers the full workflow from genome assembly QC through functional annotation and gene family evolution analysis, with a focus on identifying molecular adaptations to cold environments.

**Key species:** *Chionea alexandriana* (snowfly), *Belgica antarctica*, *Nephrotoma* spp., *Chironomus* spp., *Drosophila melanogaster*, *Anopheles gambiae*, *Aedes aegypti*, *Culex quinquefasciatus*

---

## Repository Structure

### `AFP_LSE/`
Antifreeze protein (AFP) prediction using the AFP-LSE model (Latent Space Encoding of CKSAAP features). Runs a pre-trained Keras model on protein FASTA files to classify each protein as AFP or Non-AFP, and computes the AFP percentage across multiple dipteran species.

### `blobtools/`
Genome contamination screening using BlobTools. Classifies scaffolds by taxonomic origin (BLAST hits + coverage) and filters the assembly to retain only Arthropoda and no-hit scaffolds. Includes the raw BlobTools CSV output for the snowfly HiC assembly.

### `busco/`
Genome completeness assessment using BUSCO against the diptera and insecta lineage databases. Also includes a Python script (`makepie.py`) to generate pie chart visualizations of BUSCO results.

### `cafe/`
Gene family expansion and contraction analysis using CAFE5. Includes scripts to convert OrthoFinder HOG counts to CAFE-formatted input (`orthofinder_to_cafe.R`), run CAFE5 with a fixed lambda (`caferun.sh`), process output to extract significantly expanded/contracted families per species or species pairs, and annotate results with GO terms, InterPro domains, SwissProt descriptions, AFP overlap, and expression values. Results focus on *Chionea alexandriana*- and *Belgica antarctica*-specific gene family changes.

### `orthofinder/`
OrthoFinder run for inferring orthogroups and hierarchical orthogroups (HOGs) across the dipteran species set. Input protein FASTAs are stored in `data/`. Results feed into the CAFE and downstream functional analyses.

### `iprscan.sh`
SLURM job script for running InterProScan (PANTHER + Pfam) on protein FASTAs to generate functional domain annotations and GO terms for the study species.

---

## Dependencies

- **Python:** BioPython, pandas, numpy, keras, matplotlib, goatools
- **R:** ape, data.table, rstudioapi
- **Tools:** OrthoFinder, CAFE5, InterProScan 5, BlobTools, BUSCO, seqtk, samtools
- **Environment:** Conda environments (`funcanno`, `btk_env`, `augusco`)
- **Cluster:** SLURM (Northwestern Quest HPC, allocation p31669)
