# Oracle XE

Oracle Database Express Edition 21c in Docker, one instance per `.env` file.

## What it does
Local Oracle XE instance for development. Multi-tenant: root container `XE`
plus the `XEPDB1` pluggable database.

## Running
```bash
cp template.env.example dev.env
./oracle.sh dev.env up
```
All actions (`stop`, `upgrade`, `purge`…): see [`../README.md`](../README.md#script-usage).
The first start creates the database and takes a few minutes: follow it with `./oracle.sh dev.env logs`
until `DATABASE IS READY TO USE!`.

## Access
- Listener: `localhost:1521` (`ORACLE_PORT` in the `.env`)
- Services: `XE` (root) and `XEPDB1` (PDB)
- Users: `SYS` (as `SYSDBA`) and `SYSTEM`, password `ORACLE_PWD`
- JDBC: `jdbc:oracle:thin:@//localhost:1521/XEPDB1`
- sqlplus as SYSDBA inside the container: `./oracle.sh dev.env shell`

## Data
Named volume `VOLUME_NAME` mounted at `/opt/oracle/oradata`.

## Notes
- The image is pinned to `21.3.0-xe`, the last XE release (the `latest` tag points to the same image).
  Oracle no longer publishes XE: its successor is [Oracle Free](../oracle-free/).
- JDBC driver: `com.oracle.database.jdbc:ojdbc11:23.8.0.25.04`, tested with JDK 17.0.12 LTS.
- Connection troubleshooting (ORA-28009, ORA-12505): see [`../../../notes/oracle.md`](../../../notes/oracle.md).
