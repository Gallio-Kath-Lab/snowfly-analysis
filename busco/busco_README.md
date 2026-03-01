# busco

Genome assembly completeness assessment using [BUSCO](https://busco.ezlab.org/) and result visualization.

## Scripts

**`busco_eval.sh`** — SLURM job script that runs BUSCO on the filtered, repeat-masked assembly (`Chionea_cleaned_v2.softmasked.fasta`) against two lineage databases:
- `diptera_odb10` — diptera-specific orthologs
- `insecta_odb10` — insecta-level orthologs

**`makepie.py`** — Generates a pie chart of BUSCO completeness categories (Complete, Fragmented, Missing, Duplicated) and saves it as both SVG and PNG. Edit the `sizes` array to match your BUSCO summary counts.

## Usage

```bash
# Run BUSCO (on cluster)
sbatch busco_eval.sh

# Generate pie chart
python makepie.py
```

## Output

- `busco_eval_diptera2/` and `busco_eval_insecta2/` — BUSCO result directories
- `assembly.svg` / `assembly.png` — Pie chart of completeness statistics

## Dependencies

- BUSCO (augusco conda environment)
- Python: `matplotlib`, `numpy`
