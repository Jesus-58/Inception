# DEV_DOC

## 1. Purpose

This document explains how to set up, build, run, and maintain the Inception stack as a developer.

## 2. Prerequisites

Required tools:

- Docker Engine
- Docker Compose plugin (`docker compose`)
- GNU Make
- A Linux environment or VM suitable for 42 evaluation

Required local setup:

- Domain mapping in `/etc/hosts`:
  - `127.0.0.1 <your_login>.42.fr`
- Data directories under `/home/<login>/data` (created automatically by the Makefile in this project).

## 3. Required Configuration Files

Main files used by this repository:

- `Makefile`
- `srcs/docker-compose.yml`
- `srcs/.env` (must be created locally, not committed with secrets)
- `srcs/requirements/nginx/Dockerfile`
- `srcs/requirements/wordpress/Dockerfile`
- `srcs/requirements/mariadb/Dockerfile`

Environment variables are injected from `srcs/.env` into services.

## 4. Build and Launch Workflow

From repository root:

```bash
make
```

Equivalent service-level actions:

```bash
make up
make down
make restart
make build
make rebuild
```

Manual compose (if needed):

```bash
docker compose -f srcs/docker-compose.yml up -d --build
docker compose -f srcs/docker-compose.yml down
```

## 5. Operational Commands (Containers, Images, Volumes)

Inspect current state:

```bash
docker compose -f srcs/docker-compose.yml ps
docker compose -f srcs/docker-compose.yml logs -f
```

Enter running containers:

```bash
docker exec -it nginx bash
docker exec -it wordpress bash
docker exec -it mariadb bash
```

Project cleanup using Makefile:

```bash
make clean    # remove images for stack
make vclean   # remove volumes data
make nclean   # remove network
make fclean   # clean images + volumes + network
make fcclean  # fclean + builder cache prune
```

## 6. Data Persistence Model

The project uses Docker named volumes configured in `srcs/docker-compose.yml`.

Persistent data targets:

- WordPress web files (mounted in WordPress/NGINX service paths)
- MariaDB data directory (`/var/lib/mysql`)

On host side, data is persisted under `/home/<login>/data/...` according to the project configuration.

## 7. Troubleshooting

If services do not start:

1. Verify `.env` is present and values are not empty.
2. Verify domain entry exists in `/etc/hosts`.
3. Check container logs:

```bash
docker compose -f srcs/docker-compose.yml logs nginx
docker compose -f srcs/docker-compose.yml logs wordpress
docker compose -f srcs/docker-compose.yml logs mariadb
```

4. Rebuild from clean state:

```bash
make fclean
make rebuild
make
```

## 8. Notes for Evaluation

- Keep credentials out of Git history.
- Ensure only HTTPS (`443`) is exposed publicly.
- Ensure no forbidden infinite-loop entrypoint hacks are used.
- Confirm `nginx`, `wordpress`, and `mariadb` run as independent services.