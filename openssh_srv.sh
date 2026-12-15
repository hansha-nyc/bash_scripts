# bash script
# Antman - Earth - Milky Way

#! /bin/bash

#What this script will install
# 1. Install open ssh server
# 2. Open firewall port 22
# 3. Install Python

# Any issues with permissions with the script
# use the chmod  u+x filename to change the permissions
# command to run sudo ./filename

# 1.
apt install openssh-server -y

# 2.
ufw allow ssh

# 3.
apt install python -y
