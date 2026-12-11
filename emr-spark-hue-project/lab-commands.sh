############################################
# INITIALIZE LAB PARAMETERS AND VARIABLES  #
############################################
PROJECT_INFRA_FOLDER="infra-emr-cluster"
PROJECT_FOLDER="noaa-project"
PROJECT_HOME="/home/codespace"

cd "${PROJECT_HOME}/seis745-NOAA-data-project/${PROJECT_FOLDER}"
source ../${PROJECT_INFRA_FOLDER}/project-params.sh

S3_BUCKET_NAME=`aws s3api list-buckets --query "Buckets[?starts_with(Name, 's3-noaa-project-')].Name | [0]" --output text`

############################################
# COPY FILES, CONNECT TO EMR MASTER NODE   #
############################################
PROJECT_CLUSTER_ID=`aws emr list-clusters --query "Clusters[?Name=='${PROJECT_ENV_NAME}'].Id | [0]" --output text`
aws emr wait cluster-running --cluster-id ${PROJECT_CLUSTER_ID}
PROJECT_EMR_MASTER_PUBLIC_HOST=`aws emr describe-cluster --cluster-id ${PROJECT_CLUSTER_ID} --query Cluster.MasterPublicDnsName --output text`

echo "Access HUE console here: http://${PROJECT_EMR_MASTER_PUBLIC_HOST}:8888"

ssh -i "${PROJECT_KEY_FILE}" "hadoop@${PROJECT_EMR_MASTER_PUBLIC_HOST}"

############################################
# COMMANDS ON EMR                          #
############################################

S3_BUCKET_NAME=`aws s3api list-buckets --query "Buckets[?starts_with(Name, 's3-noaa-project-')].Name | [0]" --output text`
echo "$S3_BUCKET_NAME"

pyspark --master yarn --conf spark.driver.args="$S3_BUCKET_NAME"

from pyspark.sql.functions import lit

s3_bucket = sc.getConf().get("spark.driver.args")

def import_csv_to_parquet(s3_bucket, source_directory, target_directory):
    csv_df = spark.read \
        .option("header", True) \
        .option("inferSchema", True) \
        .csv(f"s3://{s3_bucket}/raw/gsod/{source_directory}/")

    csv_df = source_df.withColumn("YEAR", lit(int(source_directory)))

    csv_df.write \
      .mode("append") \
      .partitionBy("YEAR") \
      .parquet(f"s3://{s3_bucket}/{target_directory}/")

import_csv_to_parquet(s3_bucket,"2016","parquet")
import_csv_to_parquet(s3_bucket,"2017","parquet")
import_csv_to_parquet(s3_bucket,"2018","parquet")
import_csv_to_parquet(s3_bucket,"2019","parquet")
import_csv_to_parquet(s3_bucket,"2020","parquet")
import_csv_to_parquet(s3_bucket,"2021","parquet")
import_csv_to_parquet(s3_bucket,"2022","parquet")
import_csv_to_parquet(s3_bucket,"2023","parquet")
import_csv_to_parquet(s3_bucket,"2024","parquet")
import_csv_to_parquet(s3_bucket,"2025","parquet")

exit()

exit
