# AFP_LSE

Antifreeze protein (AFP) prediction for dipteran proteomes using the [AFP-LSE model](https://github.com/Shujaat123/AFP-LSE).

## Overview

AFP-LSE predicts antifreeze proteins using a Latent Space Encoding of CKSAAP (Composition of k-Spaced Amino Acid Pairs) features fed into a pre-trained Keras model. A protein is classified as AFP if the model output probability is below 0.5.

## Scripts

**`AFP_LSE_predict.ipynb`** — Main prediction notebook. Two modes of use:
1. Predict AFPs for a single species FASTA and save results to CSV
2. Batch-process all `.fa` files in a folder and print the AFP percentage per species

## Usage

```python
# Single species
pred, names = predict_AFP('Chionea_alexandriana.nostopx.fa')

# Batch (reports AFP % per species)
# Place .fa files in data_cryo2/ and run the batch cell
```

## Output

- `chionea_protein_classifications.csv` — per-protein AFP/Non-AFP labels for *Chionea alexandriana*
- Console output of AFP percentages across species (typically 5–8%)

## Dependencies

- `keras`, `BioPython`, `numpy`, `pandas`, `matplotlib`
- Pre-trained model file: `model.h5` (not included in repo, download from AFP-LSE repository)
