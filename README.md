# dbt-learning

Practice dbt project for the **SQL + dbt Reskilling Campaign** (see the campaign brief
in Carl's Second Brain vault: `SQL-dbt-Reskilling-Campaign-Brief`).

- **Engine (Phases 0–3):** DuckDB (local, free)
- **Gym dataset:** Jaffle Shop (customers / orders / payments)
- **Pattern:** Source-to-Target Mapping → staging → intermediate → mart, proven by tests

## Setup

```bash
python3.12 -m venv venv
source venv/bin/activate
pip install dbt-core dbt-duckdb
```

## Run

```bash
source venv/bin/activate
export DBT_PROFILES_DIR=.
dbt debug      # verify connection
dbt seed       # load Jaffle Shop raw CSVs
dbt run        # build models
dbt test       # prove the contract
```
## DuckDB
duckdb /Users/Carl/dev/dbt-learning/jaffle_shop.duckdb
.exit
   