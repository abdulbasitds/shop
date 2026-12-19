# shop

A small dbt project called `shop`. Raw shop data (four CSV seeds) becomes a tested star schema in DuckDB: four `stg_` views, two dimensions and three fact tables. It is the practice project for the tutorial "CI with GitHub Actions and agent PR review".

The project has no `.github` folder yet. The tutorial adds the two workflows `dbt-ci.yml` and `claude-review.yml`. Copies of them, and of the lesson prompt, are in `downloads/`.

## Run it

Python 3.12 and a virtual environment are needed.

```sh
python3 -m venv .venv
source .venv/bin/activate
pip install dbt-core dbt-duckdb
dbt seed
dbt build
```

`dbt seed` loads the four seeds into `shop.duckdb`. `dbt build` then runs 9 models and 28 tests. Order revenue for completed and shipped orders is 24 orders and 2,880.

CI runs `dbt seed` and then `dbt build --exclude resource_type:seed`.

## Go back to the starting state

```sh
git reset --hard start && git clean -fd
```
