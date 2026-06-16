from airflow import DAG
from airflow.operators.bash import BashOperator
from datetime import datetime

with DAG(
    dag_id="oracle_to_iceberg",
    start_date=datetime(2026, 1, 1),
    schedule=None,
    catchup=False,
) as dag:

    run_spark_etl = BashOperator(
        task_id="run_spark_etl",
        bash_command="""
        docker exec spark-master /spark/bin/spark-submit --master spark://spark-master:7077 /opt/spark/jobs/oracle_to_iceberg.py
        """
    )

    run_spark_etl