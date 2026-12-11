############################################
# INITIALIZE LAB PARAMETERS AND VARIABLES  #
############################################
INFRA_DIR=/home/codespace/seis745-NOAA-data-project/infra-emr-cluster
source ${INFRA_DIR}/project-params.sh

############################################
# USE EXISTING OR CREATE NEW S3 BUCKET     #
############################################
# Create S3 bucket for project
# Use the name "s3-noaa-project-`uuidgen`"
S3_BUCKET_NAME=`aws s3api list-buckets --query "Buckets[?starts_with(Name, 's3-noaa-project-')].Name | [0]" --output text`
if [ "${S3_BUCKET_NAME}" == None ];
then
    S3_BUCKET_NAME="s3-noaa-project-`uuidgen`"
    aws s3api create-bucket --bucket ${S3_BUCKET_NAME} --no-cli-pager
fi


CIDR_SUFFIX=
if [ "${CLIENT_IP}" = "0.0.0.0" ]; then
    CIDR_SUFFIX="/0"
else
    CIDR_SUFFIX="/32"
fi

aws ec2 create-key-pair \
    --key-name "${PROJECT_KEY_NAME}" \
    --query 'KeyMaterial' \
    --output text >> "${PROJECT_KEY_FILE}"

chmod 400 "${PROJECT_KEY_FILE}" #change permissions

aws cloudformation deploy \
  --template-file ${INFRA_DIR}/template.json \
  --stack-name "${PROJECT_STACK_NAME}" \
  --capabilities CAPABILITY_NAMED_IAM \
  --parameter-overrides \
    Name="${PROJECT_ENV_NAME}" \
    BucketName="${S3_BUCKET_NAME}" \
    InstanceType=m4.large \
    ClientIP="${CLIENT_IP}${CIDR_SUFFIX}" \
    CodespaceIP="${CODESPACE_IP}/32" \
    BucketName="${S3_BUCKET_NAME}" \
    InstanceCount=2 \
    KeyPairName="${PROJECT_KEY_NAME}" \
    ReleaseLabel="emr-7.12.0" \
    EbsRootVolumeSize=32

