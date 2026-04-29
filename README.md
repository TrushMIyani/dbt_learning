# dbt Learning

This repository is set up for `dbt` learning with Snowflake.

## Quick start

1. Activate the virtual environment:
   - PowerShell: `.\.venv312\Scripts\Activate.ps1`
2. Install dependencies:
   - `python -m pip install -r requirements.txt`
3. Point dbt at the local profile in this repo:
   - `$env:DBT_PROFILES_DIR = (Get-Location).Path`
4. Verify the Snowflake setup:
   - `dbt debug`
5. Run the starter model:
   - `dbt run`

## Snowflake setup

The project uses the `airbnb` profile in `profiles.yml` and reads Snowflake credentials from environment variables.

Set these in PowerShell before connecting:

```powershell
$env:SNOWFLAKE_ACCOUNT = "your-account-id"
$env:SNOWFLAKE_USER = "your-username"
$env:SNOWFLAKE_ROLE = "your-role"
$env:SNOWFLAKE_WAREHOUSE = "your-warehouse"
$env:SNOWFLAKE_DATABASE = "your-database"
$env:SNOWFLAKE_SCHEMA = "your-schema"
$env:DBT_PROFILES_DIR = (Get-Location).Path
```

The Snowflake profile uses `authenticator: externalbrowser`, so dbt opens a browser login flow instead of requiring a private key.

Then verify the Snowflake connection:

```powershell
dbt debug
```

Run models against Snowflake:

```powershell
dbt run
dbt test
```

## Python version

Use Python `3.12` for this project. The adapters are installed in `.venv312`.

## Project structure

- `dbt_project.yml`: dbt project config
- `profiles.yml`: Snowflake connection profile
- `models/`: starter models
- `seeds/`: optional CSV seeds
