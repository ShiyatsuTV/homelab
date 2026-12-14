# MySQL 9

MySQL 9.7 (LTS) in Docker, one instance per `.env` file.

## What it does
Local MySQL 9 server for development, to test next to [MySQL 8](../mysql-8/).
Several instances can run side by side from this folder, each with its own port and volume.

## Running
```bash
cp template.env.example dev.env
./mysql.sh dev.env up
```
All actions (`stop`, `upgrade`, `purge`…): see [`../README.md`](../README.md#script-usage).

## Access
- Port: `localhost:3309` (`MYSQL_PORT` in the `.env`)
- User: `root`, password `MYSQL_ROOT_PASSWORD`
- JDBC: `jdbc:mysql://localhost:3309/`
- Client inside the container: `./mysql.sh dev.env shell`

## Data
Named volume `VOLUME_NAME` mounted at `/var/lib/mysql`.

## Notes
- The `mysql:9.7` tag follows the 9.7 patch releases: `upgrade` pulls the latest one.
- Newer, non-LTS releases exist under the `mysql:26.x` / `innovation` tags.
