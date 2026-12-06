############################################
# INITIALIZE LAB PARAMS                    #
############################################
CLIENT_IP="10.10.10.10" # Change this line
PROJECT_EC2_NAME="cole-ec2-project"
PROJECT_KEY_NAME="${PROJECT_EC2_NAME}-keypair"
PROJECT_KEY_FILE="/home/codespace/${PROJECT_KEY_NAME}.pem"
CODESPACE_IP=`curl ifconfig.me`