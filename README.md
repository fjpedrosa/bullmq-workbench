# bullmq-workbench

[Workbench](https://getworkbench.dev/) standalone con **auto-discovery multi-prefijo** de colas BullMQ.

El standalone oficial (`ghcr.io/pontusab/workbench-standalone`) requiere una lista
estática en `QUEUE_NAMES` y asume el prefijo BullMQ por defecto (`bull`). Esto deja
fuera cualquier cola nueva y cualquier cola que use un prefijo distinto.

Esta variante escanea Redis (`SCAN *:meta`) y registra **todas** las colas que
encuentra, derivando el `prefix` real de cada una. Se refresca periódicamente, de
modo que las colas nuevas aparecen solas sin reiniciar el servicio.

## Variables de entorno

| Variable               | Requerida | Default        | Descripción                                                  |
| ---------------------- | --------- | -------------- | ------------------------------------------------------------ |
| `REDIS_URL`            | sí        | —              | URL de conexión a Redis (`redis://:pass@host:6379`).         |
| `TITLE`                | no        | `All Queues`   | Título del dashboard.                                         |
| `DISCOVERY_REFRESH_MS` | no        | `60000`        | Cada cuánto re-escanea Redis buscando colas nuevas.          |
| `EXCLUDE_PREFIXES`     | no        | —              | Prefijos a ignorar, separados por coma (ej. `bull,system`).  |
| `PORT`                 | no        | `3000`         | Puerto HTTP.                                                  |

## Desarrollo

```bash
bun install
REDIS_URL=redis://localhost:6379 bun run dev
```

## Notas

- Las colas con prefijo **vacío** (`:nombre:meta`) se ignoran a propósito: BullMQ
  no maneja bien `prefix: ""`.
- El alerting de Workbench se mantiene deshabilitado (`alerts.enabled = false`)
  porque el handler se reconstruye en cada refresco.
- Construido sobre `@getworkbench/bun`, que incluye toda la UI y la API.
