"""
Airflow DAG: Daily dbt pipeline
Runs seed → test sources → run models → test models
"""
from datetime import datetime, timedelta

from airflow import DAG
from airflow.operators.bash import BashOperator

DBT_PROJECT_DIR = "/opt/dbt/adev_data_eval"

default_args = {
    "owner": "data-team",
    "depends_on_past": False,
    "start_date": datetime(2024, 1, 1),
    "retries": 2,
    "retry_delay": timedelta(minutes=5),
    "email_on_failure": True,
    "email": ["data-alerts@example.com"],
}

with DAG(
    dag_id="dbt_daily_run",
    default_args=default_args,
    description="Daily dbt pipeline: seed, test, run, test",
    schedule_interval="0 6 * * *",
    catchup=False,
    tags=["dbt", "daily"],
) as dag:

    seed = BashOperator(
        task_id="dbt_seed",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt seed --target prod",
    )

    test_sources = BashOperator(
        task_id="dbt_test_sources",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt test --select source:*",
    )

    run_staging = BashOperator(
        task_id="dbt_run_staging",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt run --select staging",
    )

    run_intermediate = BashOperator(
        task_id="dbt_run_intermediate",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt run --select intermediate",
    )

    run_marts = BashOperator(
        task_id="dbt_run_marts",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt run --select marts",
    )

    test_models = BashOperator(
        task_id="dbt_test_models",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt test --exclude source:*",
    )

    snapshot = BashOperator(
        task_id="dbt_snapshot",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt snapshot",
    )

    seed >> test_sources >> run_staging >> run_intermediate >> run_marts >> test_models >> snapshot
