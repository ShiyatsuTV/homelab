# Oracle Free

Oracle Database Free 26ai (successor of XE) in Docker, one instance per `.env` file.

## What it does
Local Oracle Free instance for development, to test next to [Oracle XE](../oracle-express/).
Multi-tenant: root container `FREE` plus the `FREEPDB1` pluggable database.

## Running
```bash
cp template.env.example dev.env
./oracle.sh dev.env up
```
All actions (`stop`, `upgrade`, `purge`…): see [`../README.md`](../README.md#script-usage).
The first start creates the database and takes a few minutes: follow it with `./oracle.sh dev.env logs`
until `DATABASE IS READY TO USE!`.

## Access
- Listener: `localhost:1522` (`ORACLE_PORT` in the `.env`), so it can run next to XE on 1521
- Services: `FREE` (root) and `FREEPDB1` (PDB)
- Users: `SYS` (as `SYSDBA`), `SYSTEM` and `PDBADMIN`, password `ORACLE_PWD`
- JDBC: `jdbc:oracle:thin:@//localhost:1522/FREEPDB1`
- sqlplus as SYSDBA inside the container: `./oracle.sh dev.env shell`

## Data
Named volume `VOLUME_NAME` mounted at `/opt/oracle/oradata`.

## Notes
- The image is pinned to `23.26.4.0` (26ai). A lighter `23.26.4.0-lite` variant exists.
- An XE volume cannot be reused here: Free is a different product, not a newer XE.
- Connection troubleshooting (ORA-28009, ORA-12505): see [`../../../notes/oracle.md`](../../../notes/oracle.md).
