# Aether Cloud Workspace & Ingress Controller

A high-performance personal cloud mesh engine and telemetry dashboard built with Go, React, and Nginx.

## Features

- **Microservices Gateway**: Unified reverse proxy routing engine.
- **Real-Time Observability**: Live metrics tracking for memory, CPU, and network throughput.
- **Edge Routing**: Declarative WebSocket transport and TLS 1.3 termination.
- **Containerized**: Multi-stage lightweight Alpine deployment.

## Environment Variables

| Variable | Default | Description |
| :--- | :--- | :--- |
| `PORT` | `8080` | Public edge ingress port assigned by platform. |
| `PANEL_SECRET_PATH` | `admin-hub` | Obfuscated dashboard path prefix. |
| `WS_SECRET_PATH` | `api/v2/stream` | Secure WebSocket streaming path. |

## Deployment

Deployable instantly on any container platform or Docker runtime.
