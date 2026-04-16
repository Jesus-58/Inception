# USER_DOC

## 1. Stack Overview

This infrastructure provides three services:

- `nginx`: HTTPS reverse proxy and public entrypoint.
- `wordpress`: PHP-FPM service running the WordPress application.
- `mariadb`: Database service used by WordPress.

Only HTTPS (`443`) is exposed publicly. Internal service communication happens through the Docker network.

## 2. Start and Stop the Project

From the project root:

```bash
make
```

This builds (if needed) and starts the stack.

Useful lifecycle commands:

```bash
make up       # start services
make down     # stop services
make restart  # restart services
```

## 3. Access the Website and Admin Panel

1. Make sure your domain points to localhost in `/etc/hosts`.
2. Open the browser with your configured domain:

- Website: `https://<your_login>.42.fr`
- Admin: `https://<your_login>.42.fr/wp-admin`

The TLS certificate is self-signed, so your browser may show a warning the first time.

## 4. Credentials Location and Management

Credentials are provided through environment variables in:

- `srcs/.env`

Typical credentials include:

- WordPress admin user/password
- WordPress normal user/password
- MariaDB database/user/password

To rotate credentials:

1. Update `srcs/.env`.
2. Restart or rebuild services:

```bash
make restart
```

If needed (fresh state):

```bash
make fclean
make
```

## 5. Check Services Health

Check containers:

```bash
docker compose -f srcs/docker-compose.yml ps
```

Check logs:

```bash
docker compose -f srcs/docker-compose.yml logs -f
```

Quick HTTPS check:

```bash
curl -kI https://<your_login>.42.fr
```

Expected behavior:

- `nginx`, `wordpress`, and `mariadb` are running.
- HTTPS responds on port `443`.
- WordPress page loads from the configured domain.

## 6. Data Persistence

Persistent data is stored on host paths under `/home/<login>/data` via Docker named volumes:

- WordPress files
- MariaDB database data

This means data survives container recreation.
