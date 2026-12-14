# SQL Server

Microsoft SQL Server 2025 in Docker, one instance per `.env` file.

## What it does
Local SQL Server for development. Several instances can run side by side
from this folder, each with its own port and volume.

## Running
```bash
cp template.env.example dev.env
./mssql.sh dev.env up
```
All actions (`stop`, `upgrade`, `purge`…): see [`../README.md`](../README.md#script-usage).

## Access
- Port: `localhost:1433` (`MSSQL_PORT` in the `.env`)
- User: `sa`, password `MSSQL_SA_PASSWORD`
- JDBC: `jdbc:sqlserver://localhost:1433;encrypt=true;trustServerCertificate=true`
- sqlcmd as `sa` inside the container: `./mssql.sh dev.env shell`

## Data
Named volume `VOLUME_NAME` mounted at `/var/opt/mssql`.

## Notes
- The `sa` password must have 8+ characters and 3 of: upper case, lower case, digit, symbol.
  Otherwise the container stops right after starting: check `./mssql.sh dev.env logs`.
- The server uses a self-signed certificate, hence `trustServerCertificate=true`
  in JDBC and `-C` for sqlcmd.
- `ACCEPT_EULA=Y` is set in `compose.yaml`.
