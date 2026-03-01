# snowfly-analysis

Analysis pipelines for the *Chionea alexandriana* (snowfly) project and comparative genomics. This repository covers functional annotation and gene family evolution analysis, with a focus on identifying molecular adaptations to cold environments.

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

### `orthofinder.sh`
SLURM job script for running OrthoFinder across all study species protein FASTAs. Infers orthogroups and hierarchical orthogroups (HOGs); output feeds into the CAFE pipeline.

### `iprscan.sh`
SLURM job script for running InterProScan (PANTHER + Pfam) on protein FASTAs to generate functional domain annotations and GO terms for the study species.

---

## Dependencies

- **Python:** BioPython, pandas, numpy, keras, matplotlib, goatools
- **R:** ape, data.table, rstudioapi
- **Tools:** OrthoFinder, CAFE5, InterProScan 5, BlobTools, BUSCO, seqtk, samtools
