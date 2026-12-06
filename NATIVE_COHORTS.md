# Optional native cohort execution

The public course analysis is complete with the bundled data. Run this extension on a machine approved to hold your AARC data, if you want a cohort comparison. Use a private copy of the repository under approved storage. Keep both source and derived outputs there.

## Intake

Set up a single directory with these inputs. CSVs may be gzip compressed.

| File | Required columns or keys |
|---|---|
| **department-faculty.csv** | Documented AARC columns **PersonId, InstitutionId, UnitRegistryId, TaxonomyLevel01Name, AADYEAR, DegreeInstitutionID, DegreeYear, DegreeTypeName**. Add **RankTypeId** if the native roster needs a rank filter. |
| **appointments.csv** | Supported instead of the native CSV. Columns **person, employer, unit, field, year, origin, degree_year, degree_type** and optional **rank**. Keep IDs as strings. |
| **coverage.csv** | **employer, unit, year, covered**. Make coverage independently auditable from documentation or a verified roster census. A true row declares that unit in sample for that year. Presence in the CSV alone cannot establish coverage. |
| **origin_countries.csv** | **origin, country**. Provide one reviewed country for each usable native degree institution ID. Use **United States** for domestic origins. Export IDs can differ from the public release’s IDs. |
| **scope.json** | A factual description of **population**, reviewed **doctoral_labels**, and optionally inclusive **years** such as `[2011, 2020]`. If the roster has been verified to match the described population, set **roster_already_scoped** to true. Otherwise supply **eligible_rank_ids** for the local delivery. Optionally give **eligible_employer_ids** when scope also requires a campus filter. |
| **field_crosswalk.csv** | Optional **source_field, field** for audited label changes. Public analysis labels are in `a_import/input/field_domains.csv`. Unmatched labels are outside the comparable taxonomy. |

A template for an already filtered extract:

```json
{
  "population": "Describe the verified local roster population and selection rules",
  "roster_already_scoped": true,
  "doctoral_labels": ["Ph.D.", "PhD", "D.Phil."],
  "years": [2011, 2020]
}
```

Set degree labels from the actual delivery and state your scope. To align with the original paper’s inclusion of equivalent doctorates, confirm the meaning of other doctorate labels before including them. Keep rank and campus filters consistent with coverage. Do not pass raw input names alongside a differently scoped canonical extract in the same directory.

## Local run

From the repository root, in the same Python environment used by the public pipeline:

```bash
umask 077
export OPENBLAS_NUM_THREADS=1
export AARC_ORIGINS_DIR=/absolute/approved/path/to/cohort-inputs
export POCS_RUN=my-private-cohorts-v1
export POCS_RUN_COHORTS=only
python -c 'import json; from pathlib import Path; p=Path("run.ipynb"); exec(compile("".join("".join(c["source"])+"\n" for c in json.loads(p.read_text())["cells"]),str(p),"exec"))'
```

**a_import** links the authorized assets, **b_prepare** creates its restricted panel, and **g_temporal** writes cohort comparisons. Inspect **a_import/output/<run>/run_status.csv**, **b_prepare/output/<run>/native/audit.json**, and **g_temporal/output/<run>/cohort_support.csv** before interpreting estimates. Native runs use the configured year bounds and keep units with declared coverage and actual roster support each year. The first supported observation of a person determines their entry year after a two-year washout. A fixed four-year block gives disjoint entry windows. Degree cohorts use each observed person’s first retained roster snapshot, conditioned on a usable degree year. All comparisons use fields with at least 100 memberships in each retained cohort. If the data support too few cohorts or fewer than four common fields with both kinds of pairs, the run records the reason and keeps the support audit.

Both **b_prepare/output/<run>/native** and **g_temporal/output/<run>** may contain restricted derivatives. Inspect your data-use terms before sharing aggregate results. Export for a paper from approved storage using the agreement’s disclosure rules.

## VACC if local memory is insufficient

Use the same files and commands under your project’s approved VACC storage. Confirm the partition with current VACC documentation. For a first memory benchmark, a short compute session with one CPU and 16 GB is a starting allocation.

```bash
srun --partition=short --time=00:30:00 --cpus-per-task=1 --mem=16G --pty bash
```

Run the native-only command there after activating the environment. Measure wall time and peak memory before scaling. Project 01’s complete public run needs no cluster allocation. The annual branch has run on synthetic fixtures. Its coverage and time requirements on actual native inputs remain unmeasured. [Running jobs](https://www.uvm.edu/vacc/docs/start_guide/running_jobs/) · [Partitions](https://www.uvm.edu/vacc/docs/beyond_basics/slurm_partitions/)
