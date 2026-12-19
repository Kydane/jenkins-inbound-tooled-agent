# Jenkins Inbound Tooled Agent

A Linux `amd64` Jenkins inbound agent image for CI jobs that build Java projects, work with artifact registries, build container images, or deploy to Kubernetes. It extends the Jenkins inbound agent with JDK 21 and runs as the `jenkins` user. It does not run a Jenkins controller.

## Use the published image

```sh
docker pull ghcr.io/kydane/jenkins-inbound-tooled-agent:main
```

The [GitHub Container Registry package](https://github.com/Kydane/jenkins-inbound-tooled-agent/pkgs/container/jenkins-inbound-tooled-agent) lists available tags and digests, including `main` and `nightly`. Use a digest if builds need to run against the same image every time.

Use the image in your Jenkins agent template, or create an inbound node on your controller and follow the [upstream inbound agent setup](https://github.com/jenkinsci/docker-agents/blob/master/README_inbound-agent.md#configuring-agents-with-this-container-image). Keep the inherited entrypoint for inbound connections, and supply the controller URL, agent name, and credentials through your Jenkins configuration or secret manager. The image does not bundle credentials or a Docker daemon. Jobs that use the Docker CLI need access to a separately configured daemon.

## Included tools

| Tool | Default version source |
| --- | --- |
| Java 21 and Jenkins Remoting | Jenkins inbound-agent `jdk21` base image |
| Maven | Version and SHA-512 in [`install-maven.sh`](install-maven.sh); executable at `/home/jenkins/tools/maven/bin/mvn` |
| JFrog CLI | JFrog’s installer |
| Docker CLI | Docker’s Debian stable APT repository |
| Podman, Buildah, and Skopeo | Debian APT repositories |
| kubectl | Kubernetes stable channel |
| Helm | Helm 3 stable channel |
| Argo CD CLI | Version and SHA-256 in [`install-argo-cli.sh`](install-argo-cli.sh) |

## Build locally

From the repository root, with Docker running:

```sh
docker build --platform linux/amd64 -t jenkins-inbound-tooled-agent:local .

docker run --rm --network none --entrypoint /bin/sh jenkins-inbound-tooled-agent:local -ec \
  'java -version; /home/jenkins/tools/maven/bin/mvn -version; kubectl version --client; helm version --short; argocd version --client --short'
```

To select a version, pass one or more `--build-arg NAME=value` options to `docker build`:

| Build argument | Accepted value |
| --- | --- |
| `KUBECTL_VERSION` | A Kubernetes release tag, for example `v1.37.4`. Follow the [kubectl version-skew policy](https://kubernetes.io/releases/version-skew-policy/) for your API server. |
| `HELM_VERSION` | A Helm 3 release tag, for example `v3.22.2`. |
| `ARGOCD_VERSION` | A stable `vMAJOR.MINOR.PATCH` release tag with a Linux `amd64` binary and its published checksum. |

## Publishing

The [Docker workflow](.github/workflows/docker-publish.yml) builds on pull requests without pushing an image. On `main`, the nightly schedule, and matching version tags, it publishes to GHCR and signs the image with Cosign.

## License

[MIT](LICENSE).
