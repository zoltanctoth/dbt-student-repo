dbt --version
dbt --debug
dbt clean  -clear target folder
dbt ls         - which models can dbt see
dbt deps       - packages available and installation
dbt parse      -validate YAML, doesn't check sql, writes manifest.json
# dbt compile     -in dbt core, Render jinja to sql files but won't check sql files, in dbt fusiom - will also check sql syntax

dbt run         - run/materialize the model
dbt test        - runs tests
dbt show        - what would a model produce
dbt build       - runs dbt seed, dbt run, dbt snapshot, dbt test in order
dbt run --empty - will parse yml , sql, syntax check the sql but doesn't take any data with it so all tables and evrything will be empty


### FLAGS IN DBT  (aka global configs) (can be conifgured with environment variables)
->  settings to change the default behaviour of of our project. basically fine- tuning how dbt runs our project.
-> they control things like visual output of logs, whether to treat specific warning messages as errors, or whether to 'fail fast' after encountering first error.
-> they are global configs because they are available for all dbt commands and they can be set in multiple places