# Shared doctoral origins across the U.S. professoriate

Final project for UVM Principles of Complex Systems, Fall 2026. See [the research report](i_report/src/research-report.md), [the data audit](ORIGINS_DATA.md), [mathematical notes](i_report/src/mathematical-notes.md), and [the presentation plan](i_report/src/presentation-plan.md). The archive contains the completed public analysis, the pinned inputs, and PDF and PNG versions of each figure.

## Reproduce the public analysis

Extract with a tool that preserves relative symlinks, such as **unzip** on Linux or macOS. Enter **pocs-doctoral-origins**. Use Python 3.10 or later. To recover the Git checkout separately from the unpacked results, run `git clone pocs-doctoral-origins.bundle doctoral-origins-code` from inside the extracted folder.

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
export OPENBLAS_NUM_THREADS=1
export POCS_RUN=my-public-run
```

Run all code cells of **run.ipynb** from the project root or use the same notebook from the terminal.

```bash
python -c 'import json; from pathlib import Path; p=Path("run.ipynb"); exec(compile("".join("".join(c["source"])+"\n" for c in json.loads(p.read_text())["cells"]),str(p),"exec"))'
```

The default **research** profile runs the full corrected release for Project 01. It uses all supported fields and observed source edges, seven references with 10,993 randomization draws, 999 employer resamples, 48 employer splits and 12,000 shock scenarios per disruption rule. The department-level prestige analysis adds six conditional references with 999 draws each. **POCS_PROFILE=quick** uses the same public population with fewer randomizations. The committed thresholds and seed are in **config.json**. Choose a new **POCS_RUN** to retain bundled results. The public analysis runs on a laptop or workstation. See the packaged run ledger for observed wall times.

For plotting changes, set **POCS_PUBLIC_RESUME=figures**, **POCS_RUN=shared-origins**, and leave the profile at **research**. This reads the completed analytical products from the same run. Set **POCS_RUN_COHORTS=1** to record an optional native path after a public run. For the separate native-only command and intake schema, see [NATIVE_COHORTS.md](NATIVE_COHORTS.md). Restricted outputs stay in the authorized copy of the workspace.

## Pipeline

| Task | Main products |
|---|---|
| **a_import** | Pinned release, country and taxonomy crosswalks, IPEDS HD2020, run ledger. An optional local-only intake links native cohort sources. |
| **b_prepare** | Edge and identifier audit, scope reconciliation, field-domain-area map, matched geographic support, and optional private balanced-roster panel. |
| **c_doctoral_origins** | Field probabilities, full observed and cosine matrices, diversity, hierarchical mass and institution contributions. |
| **d_null_models** | Exact expectations, 95% conditional references, pairwise and domain-wise maximum-statistic references, spectral diagnostics institution-specific excess contributions, and department-level prestige shuffles. |
| **e_structure** | Signed geometry, employer-block bootstrap, independent destination-group checks, leave-one-outs, taxonomy and coverage sensitivity, pair coincidence ceilings. |
| **f_perturbations** | Scenario covariance, domain exceedance and paired Monte Carlo on fixed-margin networks, source removals. |
| **g_temporal** | Optional private annual, entering and degree-cohort profiles on matched field support. |
| **h_figures** | Publication PDF figures, raster previews and **figure_inventory.csv**. |
| **i_report/src** | Research report source, mathematical notes, presentation plan, publication assessment and execution inventory. |

## Results and source contributions

The employer-margin reference closely reproduces mean cross-field overlap (1.1596% expected and 1.1612% observed). The same-domain minus different-domain gap is 0.344 percentage points. After conditioning on employer margins and source regions, 0.245 percentage points remain.

| Output | Location for the bundled `shared-origins` run |
| --- | --- |
| Observed contribution by doctoral institution | [institution_contributions.csv](c_doctoral_origins/output/shared-origins/institution_contributions.csv) |
| Signed source contributions under employer and employer-by-region references | [source_reference_contributions.csv.gz](d_null_models/output/shared-origins/source_reference_contributions.csv.gz) |
| Execution ledger | [run_status.csv](a_import/output/shared-origins/run_status.csv) |
| Figures | [h_figures/output/shared-origins/](h_figures/output/shared-origins/) |
| Report tables | [i_report/output/shared-origins/](i_report/output/shared-origins/) |

## Department-level prestige shuffle

The [prestige extension](i_report/src/prestige-results.md) tests whether faculty in the same employer and field share exact doctoral universities more often than expected given field-specific prestige sorting. It uses the field-level SpringRank table from the pinned Wapman et al. release. View the result tables and figure in `d_null_models/output/<run>/`.

To rerun only this extension from a completed public run, set `POCS_PUBLIC_RESUME=prestige` and run `run.ipynb` with the existing `POCS_RUN` and `POCS_PROFILE`. The prestige stage is also part of the full public pipeline.

For a synthetic check of the public and native workflows, set **POCS_MODE=fixture**, **POCS_RUN=fixture-local**, and **POCS_RUN_COHORTS=1**. The [corrected data license and attribution](ORIGINS_DATA.md) apply to the original public inputs.
