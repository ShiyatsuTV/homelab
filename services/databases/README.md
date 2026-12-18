# Databases

Local database containers for development: MySQL, Oracle, SQL Server and VictoriaMetrics (time series).
Each folder can run **several instances** of the same database, one per `.env` file.

| Folder | Database | Image | Default port |
|---|---|---|---|
| [`mysql-8/`](mysql-8/) | MySQL 8.4 (LTS) | `mysql:8.4` | 3306 |
| [`mysql-9/`](mysql-9/) | MySQL 9.7 (LTS) | `mysql:9.7` | 3309 |
| [`oracle-express/`](oracle-express/) | Oracle XE 21c | `container-registry.oracle.com/database/express:21.3.0-xe` | 1521 |
| [`oracle-free/`](oracle-free/) | Oracle Database Free 26ai | `container-registry.oracle.com/database/free:23.26.4.0` | 1522 |
| [`mssql/`](mssql/) | SQL Server 2025 | `mcr.microsoft.com/mssql/server:2025-latest` | 1433 |
| [`victoriametrics/`](victoriametrics/) | VictoriaMetrics (time series, Graphite input) | `victoriametrics/victoria-metrics:v1.158.0` | 8428 (HTTP), 2003 (Graphite) |

The default ports differ, so every database can run at the same time.
JDBC drivers and their Maven links: see [`notes/jdbc-drivers.md`](../../notes/jdbc-drivers.md).

## How it works

A plain `docker compose up -d` names the project after the folder it is run from,
so a second `up` from the same folder replaces the first container.
Here the project name comes from `CONTAINER_NAME` in the `.env` file instead:

- one `.env` file = one instance (its own container, port, network and volume)
- any number of instances can run from the same folder
- running `docker compose` without an `.env` file fails with a clear error
  instead of starting a misconfigured container

Every container uses `restart: "no"`: nothing starts with the PC,
an instance only runs when you start it.

## Create an instance

```bash
cd services/databases/mysql-8
cp template.env.example dev.env
```

Then edit `dev.env`:

| Variable | Meaning | Must be unique |
|---|---|---|
| `CONTAINER_NAME` | Container and compose project name | yes |
| `*_PORT` | Port published on the host | yes |
| `VOLUME_NAME` | Docker volume holding the data | yes |
| `*_IMAGE` | Image and tag to run | no |
| `VM_BIND_ADDR` | VictoriaMetrics only: `127.0.0.1` = this PC only (default), `0.0.0.0` = whole network | no |
| `*_PASSWORD` / `ORACLE_PWD` | Root / SYS / sa password (none for VictoriaMetrics) | no |

- Keep the password between **single quotes**: the value is then taken literally,
  even with `$`, `\` or `"` in it.
- The password is only applied when the volume is **created**.
  Changing it afterwards does not change the password of an existing database.
- `*.env` files are ignored by git. Only `template.env.example` is committed.

## Script usage

Each folder has its own script (`mysql.sh`, `oracle.sh`, `mssql.sh` or `victoriametrics.sh`).
The first argument is the `.env` file, the second is the action (`up` by default):

```bash
./mysql.sh <file.env> [action]
```

| Action | What it does |
|---|---|
| `up` | Create and start the container (default) |
| `upgrade` | Pull the image, then recreate the container if the image changed |
| `pull` | Download the latest build of the image tag, without touching the container |
| `start` | Start a stopped container |
| `stop` | Stop the container without removing it |
| `restart` | Restart the container |
| `down` | Remove the container and its network; **the data volume is kept** |
| `purge` | Remove the container, network **and volumes** (asks for confirmation) |
| `logs` | Follow the logs |
| `ps` | Show the container status |
| `config` | Print the resolved compose file, with the variables filled in |
| `shell` | Open the database client inside the container (`sh` for VictoriaMetrics) |

Run the script without arguments to print this help.
The `.env` path can be relative to the current folder or to the script folder,
so the script works from anywhere:

```bash
~/homelab/services/databases/mysql-8/mysql.sh dev.env up
```

### Examples

```bash
./mysql.sh dev.env up          # first start: creates the container and the volume
./mysql.sh dev.env stop        # stop at the end of the day
./mysql.sh dev.env start       # start it again, data unchanged
./mysql.sh dev.env shell       # mysql client as root
./mysql.sh dev.env purge       # delete everything, including the data
```

### Purge

`purge` lists what it is about to delete, then asks you to type the
instance name (`CONTAINER_NAME`). Any other answer aborts without deleting anything.
The image is kept, since other instances may use it.

```
This will permanently delete instance 'mysql8-dev':
  container + network
  volumes:
  - mysql8-dev
Type the instance name to confirm: mysql8-dev
```

## Upgrading

- **Same tag, newer build** (e.g. the latest `8.4.x`): `./mysql.sh dev.env upgrade`.
  `up` alone never pulls an image that is already present.
- **Another version**: change `*_IMAGE` in the `.env`, then `upgrade` (or `up`).
  Compose recreates the container with the new image and keeps the volume.
- **Major versions are one way.** MySQL and Oracle upgrade the data files on startup,
  and an older version cannot open them afterwards. Take a dump before a major upgrade.
- Oracle XE and Oracle Free are **two different products**, not two versions:
  their volumes are not compatible. Use a separate instance to test Free.
