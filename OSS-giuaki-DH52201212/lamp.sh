#!/bin/bash
# Bài 6: Cài đặt Apache + PHP + MySQL
echo "Bắt đầu cài LAMP Stack..."
# Cập nhật
sudo apt update
# Cài Apache
echo "Cài Apache..."
sudo apt install apache2 -y
sudo ufw allow 'Apache Full'
sudo systemctl enable apache2
sudo systemctl start apache2
# Cài MySQL
echo "Cài MySQL..."
sudo apt install mysql-server -y
sudo mysql_secure_installation <<EOF
 n
 y
 y
 y
 y
EOF
# Cài PHP + module
echo "Cài PHP và module..."
sudo apt install php libapache2-mod-php php-mysql php-cli -y
# Khởi động lại Apache
sudo systemctl restart apache2
# Kiểm tra
echo "=== Kiểm tra dịch vụ ==="
echo "Apache: $(systemctl is-activeapache2)"
echo "MySQL: $(systemctl is-active mysql)"
php -v | head-1

echo "LAMP đã cài xong!"
echo "Truy cập http://localhost để kiểm tra Apache"
