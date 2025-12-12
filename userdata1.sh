#!/bin/bash -xe

# Update package list and install Apache + AWS CLI
apt-get update -y
apt-get install -y apache2 

# Ensure systemd recognizes Apache
systemctl daemon-reexec

# Start Apache and enable it on boot
systemctl start apache2
systemctl enable apache2

# Get the instance ID
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

# Create a simple HTML page
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>My Portfolio</title>
  <style>
    @keyframes colorChange {
      0% { color: red; }
      50% { color: green; }
      100% { color: blue; }
    }
    h1 { animation: colorChange 2s infinite; }
  </style>
</head>
<body>
  <h1>Terraform Project Server 1</h1>
  <h2>Instance ID: <span style="color:green">$INSTANCE_ID</span></h2>
  <p>Welcome to Raheem Azeez's Channel</p>
</body>
</html>
EOF
