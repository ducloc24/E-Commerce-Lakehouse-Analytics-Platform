from pyspark.sql import SparkSession

spark = (
    SparkSession.builder
    .appName("oracle-to-iceberg")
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

spark.sql("CREATE DATABASE IF NOT EXISTS lakehouse.raw")

file_mapping = {
    "customers": "customers.csv",
    "suppliers": "suppliers.csv",
    "products": "products.csv",
    "orders": "orders.csv",
    "order_items": "order_items.csv",
    "reviews": "reviews.csv",
    "payments": "payment.csv",
    "shipments": "shipments.csv"
}

for table, file_name in file_mapping.items():

    df = (
        spark.read
        .option("header", "true")
        .option("inferSchema", "true")
        .csv(f"s3a://landing/{file_name}")
    )

    (
        df.writeTo(f"lakehouse.raw.{table}")
        .using("iceberg")
        .createOrReplace()
    )

spark.stop()