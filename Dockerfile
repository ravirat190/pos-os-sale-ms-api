# Rebuild triggered to fix LFS issue
ARG JAVA_IMAGE
FROM ${JAVA_IMAGE}
ARG STARTUP_FILE
ARG svcPath
ENV TZ UTC
ENV LANG en_US.UTF-8
ENV LC_ALL en_US.UTF-8
ENV LC_CTYPE en_US.UTF-8
ENV LANGUAGE en_US:en
RUN yum update -y && \
    yum install -y shadow-utils glibc-langpack-en && \
    yum clean all
ENV OMNISTORE_HOME /opt/omnistore-home
RUN mkdir -p /$/tmp/receipt /opt/data-ft /usr/resources/ ${OMNISTORE_HOME} ${OMNISTORE_HOME}/lib
COPY omnistore-home ${OMNISTORE_HOME}/
COPY /omnistore-home/etc/properties/app/*.properties /usr/local/
COPY base-jars/*.jar /usr/local/
COPY extn-jars/*.jar /opt/omnistore-home/lib/
COPY /omnistore-home/etc/properties/app/*.properties /usr/resources/
COPY /scripts/${STARTUP_FILE} /usr/local/startup.sh
RUN groupadd -r omnistore --gid 999 && useradd -d /home/omnistore -ms /bin/bash -r -g omnistore omnistore --uid 999
RUN chmod +x /usr/local/startup.sh
RUN chown -R omnistore:omnistore /usr/local ${OMNISTORE_HOME} /$/tmp /opt/data-ft /usr/resources/
USER omnistore
WORKDIR ${OMNISTORE_HOME}
#ENTRYPOINT ["/bin/bash", "-c", "/usr/local/startup.sh ${svcPath}"]
# CMD ["${svcPath}"]
