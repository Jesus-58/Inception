#!/bin/bash

apt-get update

# Install curl
if ! command -v curl &> /dev/null; then
	apt-get install -y curl
fi

# Install docker
if ! command -v docker &> /dev/null; then
    apt-get install -y ca-certificates curl gnupg
    install -m 0755 -d /usr/share/keyrings
    curl -fsSL https://download.docker.com/linux/debian/gpg | gpg --dearmor -o /usr/share/keyrings/docker.gpg
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/docker.gpg] https://download.docker.com/linux/debian bookworm stable" > /etc/apt/sources.list.d/docker.list
    apt-get update
    apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
    usermod -aG docker vagrant
    systemctl enable docker
    systemctl start docker
fi

# Install make
if ! command -v make &> /dev/null; then
	apt-get install -y make
fi

# Install X11 and browser
apt-get install -y xauth xorg firefox-esr filezilla

# Create user
if ! id "jesumore" &> /dev/null; then
	useradd -m -s /bin/bash jesumore
	echo "jesumore:jesumore" | chpasswd
fi

usermod -aG sudo jesumore
usermod -aG docker jesumore

# Hosts
if ! grep -q "jesumore.42.fr" /etc/hosts; then
	echo "127.0.0.1  jesumore.42.fr" >> /etc/hosts
fi

# Copy files
mkdir -p /home/jesumore/inception
cp -r /tmp/srcs /home/jesumore/inception
cp /tmp/Makefile /home/jesumore/inception/Makefile
chown -R jesumore:jesumore /home/jesumore/inception
chown jesumore:jesumore /home/jesumore/inception/Makefile

sudo sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
sudo systemctl restart sshd
