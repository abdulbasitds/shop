# dbt rules for the shop project

## Layers and folders
- models/staging: one model per raw table, cleaning only
- models/marts: dim_ and fct_ models, built from staging
- Never put a model in the models root

## Naming
- Staging models: stg_<table>, for example stg_products
- Mart models: dim_<thing> and fct_<event>
- One model per file; the file name is the model name

## SQL style
- Lowercase keywords and names
- List every column, never select *
- Use CTEs, not nested subqueries

## Working rules
- After a change, run dbt build --select <model>
- Never edit files in seeds/
- Read docs/raw_profile.md before writing a model
- Read docs/data_dictionary.md before writing any SQL
- fct_orders has one row per completed or shipped order

## Guardrails
- Never open `seeds/raw_customers.csv`.
- Never select raw names or emails.
- Always run dbt with `--select`.
- Never run a bare `dbt build`.
- Never use `--full-refresh`. Ask me first.
- Preview data with this command:
  `dbt show --select <model> --limit 10`
