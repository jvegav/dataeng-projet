# Project 2 submission checklist

Implemented in the repository:

- Airflow DAG: ingestion → Python/Postgres load → daily facts → quality gate → dbt build/test.
- Two primary source files plus the MET reference file, with `SAMPLE` and date/volume parameters.
- Postgres/PostGIS medallion storage: `bronze` snapshots, `staging`, and `dw` serving star schema.
- dbt project with four silver models, seven gold dimensions, one gold fact, YAML documentation and tests.
- Idempotent loaders, SCD2 users, constraints, analytical queries Q1–Q8, diagrams and README runbook.

Before submitting:

1. Run the stack and capture the successful Airflow graph.
2. Capture the successful `dbt_build_and_test` log showing tests pass.
3. Add those two screenshots to `Report.pdf` (maximum five pages).
4. Confirm the group member names, roles and percentages in the report and README.
5. Include the LLM disclosure link in the report.
