#! /bin/bash
#Script Name: user_add.sh
#Description: Creates a new Linux user, add them to a group and sets secure permissions on their home directory.
# AUTHOR: Molise Takama
#Usage Guide: sudo ./user_add.sh UserName GroupName

# 1. Check if correct number of arguments were provided
if [ $# -ne 2 ]; then
echo "Usage Guide: $0 UserName GroupName"
exit 1
fi
# 2. Store arguments in variables
UserName=$1
GroupName=$2

# 3. Check if script run as root
if [ $EUID -ne 0 ]; then
echo "Error: Please run as root with sudo"
exit 1
fi

# 4. check if user already exist
#if id "$UserName" > /dev/null & 2; then
#echo "Error: user $UserName already exits"
#exit 1
#fi

# 5. Check if the group already exit
if ! getent group $GroupName > /dev/null; then
groupadd $GroupName
echo "group $GroupName has been successfully added"
fi
# 6. Create the user with home directory
useradd -g "$GroupName" "$UserName" -m -b /home/$UserName

# 7. Set password for the new user
echo " Set password for $UserName"
passwd "$UserName"

# 8. Secure the home directory permission
chmod 750 /home/$UserName

# 9. Success message
echo "- - - - - - - - - - - - - - - - - - "
echo "Successful User $UserName created"
echo "Added to Group: $GroupName"
echo "Home directory: /home/$UserName"
echo "Permisssion: 750"
echo "- - - - - - - - - - - - - - - - - - " 
