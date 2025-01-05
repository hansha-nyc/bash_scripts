# install ansible on ubuntu linux server(s).

#!/bin/sh

# print 
echo "Pre install files before ansible is installed"

sudo apt-get update
sudo apt-get install -y software-properties-common
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt-get install -y ansible
