#!/bin/bash
# System Updates
yum update -y
yum install -y docker amazon-cloudwatch-agent
yum install -y git

# Configure System Limits
cat > /etc/security/limits.d/custom.conf <<EOL
*          soft    nproc     2048
*          hard    nproc     4096
*          soft    nofile    4096
*          hard    nofile    8192
EOL

# Install and Configure Docker
systemctl start docker
systemctl enable docker

# Install Docker Compose
curl -L "https://github.com/docker/compose/releases/download/v2.18.1/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Create application directory
mkdir -p /opt/application
cd /opt/application

# Clone application repository
git clone https://github.com/brandonwilliams-tech/Assignment4-1269-bwilliams.git .

# Setup Docker Compose service
cat > /etc/systemd/system/docker-compose-app.service <<EOL
[Unit]
Description=Docker Compose Application Service
Requires=docker.service
After=docker.service

[Service]
Type=oneshot
RemainAfterExit=yes
WorkingDirectory=/opt/application
ExecStart=/usr/local/bin/docker-compose up -d
ExecStop=/usr/local/bin/docker-compose down
TimeoutStartSec=0
Restart=on-failure
RestartSec=5s

# Security Options
NoNewPrivileges=yes
ProtectSystem=full
ProtectHome=read-only
PrivateTmp=yes

[Install]
WantedBy=multi-user.target
EOL

# Start services
systemctl daemon-reload
systemctl enable docker-compose-app
systemctl start docker-compose-app