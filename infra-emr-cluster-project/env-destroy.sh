############################################
# INITIALIZE LAB PARAMETERS AND VARIABLES  #
############################################
INFRA_DIR=/home/codespace/seis745-NOAA-data-project/infra-emr-cluster
source ${INFRA_DIR}/project-params.sh

############################################
# DELETE LAB RESOURCES                     #
############################################
aws cloudformation delete-stack --stack-name "${PROJECT_STACK_NAME}"
aws ec2 delete-key-pair --key-name "${PROJECT_KEY_NAME}"
rm -f "${PROJECT_KEY_FILE}"
aws cloudformation wait stack-delete-complete --stack-name "${PROJECT_STACK_NAME}"