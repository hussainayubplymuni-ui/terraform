
#!/bin/bash

# Update the package list so Linux knows about the latest available packages.
apt update -y

# Install Nginx web server.
apt install nginx -y

# Create an HTML homepage.
# echo produces the HTML text.
# The pipe (|) sends that text to tee.
# tee writes the text into the index.html file.
# /var/www/html is Nginx's default website directory.
# We don't use sudo because we are already root.
echo "<h1>Welcome to Hussain's Website!</h1>" | tee /var/www/html/index.html

# Start the Nginx web server.
systemctl start nginx

# Enable Nginx so it starts automatically when the system boots.
systemctl enable nginx
