*This project has been created as part
of the 42 curriculum by jesumore.*

# Inception

`Inception` is a systems administration project aimed at expanding knowledge about virtualization using `Docker`. The project consists of creating a small infrastructure composed of different services under specific rules, all running in `Docker` containers orchestrated with `docker-compose`.

## 🎯 Objectives

- Configure a complete infrastructure using Docker
- Manage web services with NGINX, WordPress, and MariaDB
- Configure SSL/TLS for secure connections
- Implement additional services (bonus)

## 🏗️ Architecture

The infrastructure is composed of the following main services:

### Core Services

- `NGINX`: Web server with TLSv1.2/TLSv1.3 support
- `WordPress`: Content management system to create and manage websites
- `MariaDB`: Database for WordPress

## 📁 Project Structure

```
inception/
├── Makefile
└── srcs/
    ├── docker-compose.yml
    ├── env_template
    └── requirements/
        ├── nginx/
        │   ├── Dockerfile
        │   └── conf/
        │       └── nginx.conf
        ├── wordpress/
        │   ├── Dockerfile
        │   └── conf/
        │       └── config.sh
        └── mariadb/
            ├── Dockerfile
            └── conf/
                └── config.sh
```

## ⚙️ Configuration

### Environment Variables

The `.env` file must contain all sensitive variables:

```env
DOMAIN_NAME=localhost
USER_NAME=user_name
USER_PASS=user_pass
ADMIN_NAME=admin_name
ADMIN_PASS=admin_pass
```

## 🔧 Installation and Usage

### Installation steps

1. **Clone the repository**:
   ```bash
   git clone git@github.com:jesus-58/Inception.git
   cd Inception
   ```

2. **Configure environment variables**:
   ```bash
   mv srcs/env_template srcs/.env
   # Edit srcs/.env with your values
   ```

4. **Build and run**:
   ```bash
   make
   ```

5. **Access services**:
   - WordPress: https://jesumore.42.fr/
   - WordPress (Admin Panel): https://jesumore.42.fr/wp-admin

### Makefile commands

- `make`: Build and start all services
- `make up`: Build and start all services
- `make down`: Stop all containers
- `make restart`: Restart all services
- `make build`: Build container images
- `make rebuild`: Rebuild images without cache
- `make clean`: Remove images
- `make iclean`: Remove images
- `make vclean`: Remove volumes
- `make nclean`: Remove the network
- `make fclean`: Remove images, volumes, and network
- `make fcclean`: Full cleanup including cache

## 📊 Services and Ports

| Service   | Internal Port | External Port | Description              |
|-----------|---------------|---------------|--------------------------|
| NGINX     | 443           | 443           | Main web server with SSL |
| WordPress | 9000          | -             | Wordpress web service    |
| MariaDB   | 3306          | -             | Database                 |

## 🔒 Security Features

- `SSL/TLS`: Only TLSv1.2 and TLSv1.3 allowed
- `Single exposed port`: Web access only through port 443
- `Environment variables`: No hard-coded credentials
- `Non-default usernames`: Custom usernames for better security
- `Network isolation`: Internal services not directly accessible from outside

## 📚 Useful Resources

- [Docker Documentation](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [NGINX Documentation](https://nginx.org/en/docs/)
- [WordPress Documentation](https://wordpress.org/documentation/)
- [MariaDB Documentation](https://mariadb.com/kb/en/documentation/)

---

## 📄 License

This project is licensed under the WTFPL – [Do What the Fuck You Want to Public License](http://www.wtfpl.net/about/).

---
