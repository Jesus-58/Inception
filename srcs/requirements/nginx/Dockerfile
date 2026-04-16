# Debian image
FROM debian:bookworm

# Install Nginx
RUN apt-get update && apt-get install -y nginx openssl curl

# Clean up
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# Generate a self-signed SSL certificate and key
RUN mkdir -p /etc/nginx/ssl /usr/share
RUN openssl req -x509 -nodes -days 42 -newkey rsa:2048 \
	-out	/etc/nginx/ssl/inception.crt \
	-keyout /etc/nginx/ssl/inception.key \
	-subj "/C=ES/ST=Andalucia/L=Malaga/O=42 Malaga/OU=42/CN=inception"

COPY conf/nginx.conf /etc/nginx/nginx.conf

# Execute config script
ENTRYPOINT ["nginx", "-g", "daemon off;"]

EXPOSE 443
