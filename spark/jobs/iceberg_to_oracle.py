from pyspark.sql import SparkSession

spark = (
    SparkSession.builder
    .appName("iceberg-to-oracle-dtm")
    .config("spark.sql.catalog.lakehouse", "org.apache.iceberg.spark.SparkCatalog")
    .config("spark.sql.catalog.lakehouse.type", "hive")
    .config("spark.sql.catalog.lakehouse.uri", "thrift://hive-metastore:9083")
    .config("spark.sql.catalog.lakehouse.warehouse", "s3a://warehouse/")
    .config("spark.hadoop.fs.s3a.endpoint", "http://minio:9000")
    .config("spark.hadoop.fs.s3a.access.key", "minio_access_key")
    .config("spark.hadoop.fs.s3a.secret.key", "minio_secret_key")
    .config("spark.hadoop.fs.s3a.path.style.access", "true")
    .config("spark.hadoop.fs.s3a.connection.ssl.enabled", "false")
    .getOrCreate()
)

oracle_url = "jdbc:oracle:thin:@oracle:1521/XEPDB1"
oracle_user = "lakeuser"
oracle_password = "lakepass"
oracle_driver = "oracle.jdbc.OracleDriver"

mart_tables = {
    "lakehouse.mart_mart.mart_sales_daily": "DTM_SALES_DAILY",
    "lakehouse.mart_mart.mart_product_performance": "DTM_PRODUCT_PERFORMANCE",
    "lakehouse.mart_mart.mart_customer_value": "DTM_CUSTOMER_VALUE",
}

for iceberg_table, oracle_table in mart_tables.items():
    print(f"Loading {iceberg_table} -> Oracle {oracle_table}")

    df = spark.table(iceberg_table)

    (
        df.write
        .format("jdbc")
        .option("url", oracle_url)
        .option("dbtable", oracle_table)
        .option("user", oracle_user)
        .option("password", oracle_password)
        .option("driver", oracle_driver)
        .mode("overwrite")
        .save()
    )

    print(f"Done {oracle_table}")

spark.stop()