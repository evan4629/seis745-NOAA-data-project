############################################
# INITIALIZE LAB PARAMS AND AWS CLI        #
############################################
CLIENT_IP="10.10.10.10" # Change this line
PROJECT_ENV_NAME="project-emr-cluster"
PROJECT_STACK_NAME="${PROJECT_ENV_NAME}-stack"
PROJECT_KEY_NAME="${PROJECT_ENV_NAME}-keypair"
PROJECT_KEY_FILE="/home/codespace/${PROJECT_KEY_NAME}.pem"
CODESPACE_IP=`curl ifconfig.me`