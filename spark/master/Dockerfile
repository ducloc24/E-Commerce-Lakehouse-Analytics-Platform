FROM bde2020/spark-master:3.3.0-hadoop3.3
USER root
ADD https://repo1.maven.org/maven2/org/apache/iceberg/iceberg-spark-runtime-3.3_2.12/1.3.1/iceberg-spark-runtime-3.3_2.12-1.3.1.jar /spark/jars/
ADD https://repo1.maven.org/maven2/com/oracle/database/jdbc/ojdbc8/19.22.0.0/ojdbc8-19.22.0.0.jar /spark/jars/
# Thêm 2 dòng này
ADD https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-aws/3.3.4/hadoop-aws-3.3.4.jar /spark/jars/
ADD https://repo1.maven.org/maven2/com/amazonaws/aws-java-sdk-bundle/1.12.262/aws-java-sdk-bundle-1.12.262.jar /spark/jars/
RUN chmod 644 /spark/jars/*.jar