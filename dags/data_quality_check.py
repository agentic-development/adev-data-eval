"""
Airflow DAG: Data quality checks
Runs Great Expectations validation suite after dbt models are built
"""
from datetime import datetime, timedelta

from airflow import DAG
from airflow.operators.bash import BashOperator

GE_PROJECT_DIR = "/opt/dbt/adev_data_eval/great_expectations"

default_args = {
    "owner": "data-team",
    "depends_on_past": False,
    "start_date": datetime(2024, 1, 1),
    "retries": 1,
    "retry_delay": timedelta(minutes=2),
}

with DAG(
    dag_id="data_quality_check",
    default_args=default_args,
    description="Run Great Expectations data quality checks",
    schedule_interval="0 8 * * *",
    catchup=False,
    tags=["quality", "great-expectations"],
) as dag:

    validate_customers = BashOperator(
        task_id="validate_raw_customers",
        bash_command=(
            f"cd {GE_PROJECT_DIR} && "
            "great_expectations checkpoint run raw_customers_checkpoint"
        ),
    )

    validate_orders = BashOperator(
        task_id="validate_raw_orders",
        bash_command=(
            f"cd {GE_PROJECT_DIR} && "
            "great_expectations checkpoint run raw_orders_checkpoint"
        ),
    )

    [validate_customers, validate_orders]
