# Docker — Install on Fedora

Docker CE install on Fedora, with the user added to the `docker` group.

## Steps

### 1. Remove old versions
```bash
sudo dnf remove docker \
                docker-client \
                docker-client-latest \
                docker-common \
                docker-latest \
                docker-latest-logrotate \
                docker-logrotate \
                docker-selinux \
                docker-engine-selinux \
                docker-engine
```

### 2. Install Docker CE
```bash
sudo dnf config-manager addrepo --from-repofile https://download.docker.com/linux/fedora/docker-ce.repo
sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable docker
sudo systemctl start docker
```

### 3. Add your user to the docker group
```bash
sudo groupadd docker
sudo usermod -aG docker shiyatsu
getent group docker
```

Log out / log back in to activate the group in the session.

## Verification
- `docker run hello-world` works **without `sudo`**
- `docker --version` responds

## Containers and boot

`systemctl enable docker` starts the Docker **daemon** at boot.
Containers only start with it if their restart policy asks for it
(`always` or `unless-stopped`).

The services in this repo use `restart: "no"`: nothing starts with the PC,
each container runs only when started by hand
(see [`services/databases/`](../../services/databases/)).

Check the policy of the existing containers:
```bash
docker inspect -f '{{.Name}} {{.HostConfig.RestartPolicy.Name}}' $(docker ps -aq)
```

Change it on a container without stopping it:
```bash
docker update --restart=no <container>
```

A compose project gets the new policy on its next `docker compose up -d`,
which recreates the container (named volumes are kept).
