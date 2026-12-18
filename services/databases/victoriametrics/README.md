# VictoriaMetrics

Prometheus + Graphite compatible time-series database, one instance per `.env` file.

## What it does
Local metrics storage for the homelab. Receives Graphite plain text and exposes an HTTP UI/API.
Several instances can run side by side from this folder, each with its own ports and volume.

## Running
```bash
cp template.env.example dev.env
./victoriametrics.sh dev.env up
```
Same actions as the database scripts (`stop`, `upgrade`, `purge`…):
see [`../README.md`](../README.md#script-usage).
Here `shell` opens `sh` inside the container.

## Access
- HTTP API: `http://localhost:8428` (`VM_HTTP_PORT` in the `.env`)
- UI (vmui): http://localhost:8428/vmui
- Graphite ingestion (TCP): `localhost:2003` (`VM_GRAPHITE_PORT`)
- Reachable **from this PC only** by default (`VM_BIND_ADDR=127.0.0.1`).
  VictoriaMetrics has no authentication: set `VM_BIND_ADDR=0.0.0.0` only when another
  machine or a Docker container has to send metrics, and only on a trusted network.
- Quick test:
  ```bash
  echo "test.metric 42 $(date +%s)" | nc -q0 localhost 2003
  curl -s 'http://localhost:8428/api/v1/export' -d 'match[]=test.metric'
  ```
  A `/api/v1/query` only returns points older than 30 s (`-search.latencyOffset`).

## Data
Named volume `VOLUME_NAME` mounted at `/victoria-metrics-data`.
Data older than `VM_RETENTION_PERIOD` is deleted (a number alone = months, or `30d`, `2w`, `1y`; default `1`).

## Notes
- The image tag is pinned in the `.env` (`VM_IMAGE`). To move to another version,
  change it and run `upgrade`: the volume is kept.
- `restart: "no"`: the container never starts with the PC, only on demand.
