#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="/home/jenkins/tools"
BASE_URL="https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven"

mkdir -p "${INSTALL_DIR}"
cd /tmp

LATEST_VERSION="3.10.3"
SHA512_HASH="7d3df2acfb4fd2a6e0e2bd19509e336484cc7c205e6c26bdba4cf5656a6513ee64d97e8de0350eb484b8e905c9b4b0058b9a14086293fed788599b593a3c16ff"
#LATEST_VERSION="3.9.11"
#SHA512_HASH="bcfe4fe305c962ace56ac7b5fc7a08b87d5abd8b7e89027ab251069faebee516b0ded8961445d6d91ec1985dfe30f8153268843c89aa392733d1a3ec956c9978"
MAVEN_DIR="apache-maven-${LATEST_VERSION}"
TARBALL="${MAVEN_DIR}-bin.tar.gz"

echo "${BASE_URL}/${LATEST_VERSION}/${TARBALL}"

curl -fsSLO "${BASE_URL}/${LATEST_VERSION}/${TARBALL}"

echo "${SHA512_HASH}  ${TARBALL}" | sha512sum -c -

tar -xzf "${TARBALL}" --no-same-owner --no-same-permissions
mv "${MAVEN_DIR}" "${INSTALL_DIR}/"

rm -rf "/tmp/${TARBALL}" "/tmp/${TARBALL}.sha512"

ln -s /home/jenkins/tools/apache-maven-${LATEST_VERSION}/ /home/jenkins/tools/maven
