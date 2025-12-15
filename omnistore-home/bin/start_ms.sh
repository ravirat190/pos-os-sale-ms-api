#!/bin/sh

# ##################################################################################################### ##
# ##################################################################################################### ##
# #                                                                                                     ##
# # Author : Debashis D                                                                                 ##
# # Company : TCS                                                                                       ##
# # File : Script to run micro services in local environment                                            ##
# #                                                                                                     ##
# ##################################################################################################### ##
# ##################################################################################################### ##

# Set Omnistore Home as per your environment

OMNISTORE_HOME=/c/open/junk/omnistore-home;export OMNISTORE_HOME


# Set Fat Jar Name with Path

FAT_JAR=/c/open/junk/os-salereturn/omnistore-ms-sale-return-services-8.1.01-RELEASE.jar;export FAT_JAR

java -DOMNISTORE_HOME=${OMNISTORE_HOME} -jar ${FAT_JAR} --spring.config.location=classpath:/application-properties/os-salereturn-default-application.properties --spring.config.additional-location=${OMNISTORE_HOME}/etc/properties/app/os-salereturn-custom-application.properties