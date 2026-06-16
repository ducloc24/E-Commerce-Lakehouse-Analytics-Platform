FROM apache/hive:3.1.3

USER root

ADD https://repo1.maven.org/maven2/mysql/mysql-connector-java/8.0.30/mysql-connector-java-8.0.30.jar /opt/hive/lib/
ADD https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-aws/3.1.3/hadoop-aws-3.1.3.jar /opt/hive/lib/
ADD https://repo1.maven.org/maven2/com/amazonaws/aws-java-sdk-bundle/1.11.271/aws-java-sdk-bundle-1.11.271.jar /opt/hive/lib/

# Fix Guava conflict
RUN rm -f /opt/hive/lib/guava-*.jar && \
    rm -f /opt/hadoop/share/hadoop/common/lib/guava-*.jar

ADD https://repo1.maven.org/maven2/com/google/guava/guava/27.0-jre/guava-27.0-jre.jar /opt/hive/lib/
ADD https://repo1.maven.org/maven2/com/google/guava/guava/27.0-jre/guava-27.0-jre.jar /opt/hadoop/share/hadoop/common/lib/

RUN chmod 644 /opt/hive/lib/*.jar /opt/hadoop/share/hadoop/common/lib/*.jar