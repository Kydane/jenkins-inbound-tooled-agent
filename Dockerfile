FROM registry.hub.docker.com/jenkins/inbound-agent:jdk21
LABEL authors="Kydane"

USER root
RUN apt update && apt-get install gettext-base
COPY install-maven.sh /usr/local/bin/install-maven.sh
COPY install-docker-cli.sh /usr/local/bin/install-docker-cli.sh
COPY install-jfrog-cli.sh /usr/local/bin/install-jfrog-cli.sh
COPY install-argo-cli.sh /usr/local/bin/install-argo-cli.sh
COPY install-podman.sh /usr/local/bin/install-podman.sh
COPY install-helm.sh /usr/local/bin/install-helm.sh
COPY install-kubectl.sh /usr/local/bin/install-kubectl.sh
# Optional build-time pin; empty keeps the installer's stable-channel default.
ARG KUBECTL_VERSION
RUN chmod +x /usr/local/bin/install-maven.sh \
 && chmod +x /usr/local/bin/install-docker-cli.sh \
 && chmod +x /usr/local/bin/install-jfrog-cli.sh \
 && chmod +x /usr/local/bin/install-argo-cli.sh \
 && chmod +x /usr/local/bin/install-podman.sh \
 && chmod +x /usr/local/bin/install-helm.sh \
 && chmod +x /usr/local/bin/install-kubectl.sh \
 && /usr/local/bin/install-maven.sh \
 && /usr/local/bin/install-docker-cli.sh \
 && /usr/local/bin/install-jfrog-cli.sh \
 && /usr/local/bin/install-argo-cli.sh \
 && /usr/local/bin/install-podman.sh \
 && /usr/local/bin/install-helm.sh \
 && /usr/local/bin/install-kubectl.sh \
 && chown -R jenkins:jenkins /home/jenkins/tools

USER jenkins
