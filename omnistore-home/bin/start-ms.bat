
# ##################################################################################################### ##
# ##################################################################################################### ##
# #                                                                                                     ##
# # Author : Debashis D                                                                                 ##
# # Company : TCS                                                                                       ##
# # File : Script to run micro services in local environment                                            ##
# #                                                                                                     ##
# ##################################################################################################### ##
# ##################################################################################################### ##



@rem Set Omnistore Home as per your environment

set OMNISTORE_HOME=D:\open\junk\cr-ms


@rem Set Fat Jar Name with Path

set FAT_JAR=D:\open\junk\cr-ms\omnistore-ms-sale-return-services-8.1.01-RELEASE.jar

java -DOMNISTORE_HOME=%OMNISTORE_HOME% -jar %FAT_JAR% --spring.config.location=classpath:/application-properties/os-salereturn-default-application.properties --spring.config.additional-location=%OMNISTORE_HOME%\etc\properties\app\os-salereturn-custom-application.properties

