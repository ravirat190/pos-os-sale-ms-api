#!/bin/sh
# Exit immediately if a command fails
set -e

APP_NAME=$1
if [ -z "${APP_NAME}" ]; then
  echo "FATAL: Missing required application name argument."
  echo "Usage: startup.sh <app-name>"
  exit 1
fi
echo "INFO: Application name set to: ${APP_NAME}"

echo "INFO: Ensuring temp directory exists at ${OMNISTORE_HOME}/logs/tmp"
mkdir -p "${OMNISTORE_HOME}/logs/tmp"

if [ -z "${JAVA_HEAP_ARGS}" ]; then
    JAVA_HEAP_ARGS="-XX:MaxRAMPercentage=75.0 -XX:InitialRAMPercentage=50.0 -XX:MaxMetaspaceSize=256m"
fi
echo "INFO: Using Java Heap Args: ${JAVA_HEAP_ARGS}"

# Use shell globbing instead of find
JAR_FILE=""
for jar in /usr/local/*.jar; do
    if [ -f "$jar" ]; then
        JAR_FILE="$jar"
        break
    fi
done

if [ -z "${JAR_FILE}" ] || [ ! -f "${JAR_FILE}" ]; then
    echo "FATAL: No .jar file found in /usr/local directory."
    exit 1
fi
echo "INFO: Found application JAR at: ${JAR_FILE}"

# Read each secret file and export its content to an environment variable.
export DB_URL=$(cat /mnt/secrets/db_url)
export DB_USERNAME=$(cat /mnt/secrets/db_username)
export DB_PASSWORD=$(cat /mnt/secrets/db_password)
export REDIS_HOST=$(cat /mnt/secrets/redis_host)
export REDIS_PASSWORD=$(cat /mnt/secrets/redis_password)
            
echo "Secrets exported... in startup file"
cp /etc/omnistore-config/os-salereturn-custom-application.properties /usr/local/os-salereturn-custom-application.properties
echo "Starting Application..."
# sleep 360
exec java ${JAVA_HEAP_ARGS} \
  -Djava.io.tmpdir=${OMNISTORE_HOME}/logs/tmp \
  -DOMNISTORE_HOME=${OMNISTORE_HOME} \
  -jar "${JAR_FILE}" \
  --spring.config.additional-location=/usr/local/${APP_NAME}-custom-application.properties,optional:/usr/local/loader.properties \
  --spring.config.location=classpath:/application-properties/${APP_NAME}-default-application.properties
