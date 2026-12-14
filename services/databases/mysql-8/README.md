# MySQL 8

MySQL 8.4 (LTS) in Docker, one instance per `.env` file.

## What it does
Local MySQL server for development. Several instances can run side by side
from this folder, each with its own port and volume.

## Running
```bash
cp template.env.example dev.env
./mysql.sh dev.env up
```
All actions (`stop`, `upgrade`, `purge`…): see [`../README.md`](../README.md#script-usage).

## Access
- Port: `localhost:3306` (`MYSQL_PORT` in the `.env`)
- User: `root`, password `MYSQL_ROOT_PASSWORD`
- JDBC: `jdbc:mysql://localhost:3306/`
- Client inside the container: `./mysql.sh dev.env shell`

## Data
Named volume `VOLUME_NAME` mounted at `/var/lib/mysql`.

## Notes
- The `mysql:8.4` tag follows the 8.4 patch releases: `upgrade` pulls the latest one.
- Moving a volume to MySQL 9 is a one-way upgrade: dump the data first.
