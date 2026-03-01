#!/bin/bash

# Update system
yum update -y

# Install Apache Web Server
yum install httpd -y

# Start Apache
systemctl start httpd

# Enable Apache on boot
systemctl enable httpd

# Create sample web page
echo "<h1>AWS Auto Scaling Assignment - Running Successfully</h1>" > /var/www/html/index.html