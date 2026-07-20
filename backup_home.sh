#! /bin/bash
# Linux user toolkit -Backup Home script
# Script name: backup_home.sh
# Description: The script backup the home directory of the specified user account in the /var/backups dirrctory
# AUTHOR: Molise Takama
# Usage Guide: sudo ./backup_home.sh UserName

# Check if username is given
if [ $# -ne 1 ];then
echo "Usage Guide: $0 Username"
exit 1
fi

UserName=$1
DATE=$(date + %y-%m-%d_%H:%M:%S)
BACKUP_DIR="/var/backups"
SOURCE_DIR="/home/$UserName"
BACKUP_FILE="$BACKUP_DIR/${UserName}_home_$DATE.tar.gz"

if [ $EUID -ne 0 ];then
echo "Please run the script as root (sudo)"
exit 1
fi

# Check if username exist
if ! id $UserName > /dev/null 2>&1; then
echo "UserName no recognized"
exit 1
fi

# Create a backup directory if it doesnot exist
mkdir -p $BACKUP_DIR

echo "Backing up SOURCE_DIR to BACKUP_FILE...."
tar -czf "$BACKUP_FILE" "$SOURCE_DIR"

if [ $? -eq 0 ]; then
chmod 600 "$BACKUP_FILE"
echo "Success! Backup created at: $BACKUP_FILE"
ls -lh "$BACKUP_FILE"
else 
echo "ERROR: Backup Failed"
exit 1
fi
exit 0
