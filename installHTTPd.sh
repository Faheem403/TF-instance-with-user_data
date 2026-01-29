#! /bin/bash
sudo yum install httpd -y
cd /var/www/html
echo "<h1> Sniffer Learning App - 1 </h1>" > index.html
sudo systemctl enable httpd
sudo systemctl start httpd