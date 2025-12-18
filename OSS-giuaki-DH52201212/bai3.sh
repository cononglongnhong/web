#!/bin/bash
read -p "Nhập a: " a
read -p "Nhập b: " b

if [ $a -eq 0 ]; then
    if [ $b -eq 0 ]; then
        echo "Phương trình vô số nghiệm"
    else
        echo "Phương trình vô nghiệm"
    fi
else
    x=$(echo "scale=2; -$b / $a" | bc)
    echo "Nghiệm của phương trình là x = $x"
fi
echo "===========================================";
echo "================Bai 4===========================";

# Bài 4: Kiểm tra user trong file, tạo nếu chưa tồn tại

FILE="users.txt"

# Kiểm tra file tồn tại
if [ ! -f "$FILE" ]; then
    echo "File $FILE không tồn tại!"
    exit 1
 fi
 read -p "Nhập username cần kiểm tra: " username
# Tìm trong file
if grep -q "^$username:" "$FILE"; then
    echo "User '$username' đã tồn tại."
 else
    read -p "User chưa tồn tại. Nhập password mới: " password
    echo "$username:$password" >> "$FILE"
    echo "Đã tạo user: $username"
fi

echo "===========================================";
echo "================Bai 5===========================";
# Bài 5: Cài đặt LibreOffice
echo "Đang cập nhật danh sách gói..." sudo apt update
echo "Đang
cài đặt LibreOffice..."
sudo apt install libreoffice
libreoffice-l10n-vi -y

echo "Cài đặt hoàn tất! Gõ 'libreoffice' để mở."


