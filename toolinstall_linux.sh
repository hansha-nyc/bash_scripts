#!/bin/bash

echo "Installing/Updating VSCode..."
VSCODE_DEB_FILE="${HOME}/vscode.deb"
curl -L "https://go.microsoft.com/fwlink/?LinkID=760868" > "${VSCODE_DEB_FILE}"
sudo apt-get -y install "${VSCODE_DEB_FILE}"
rm "${VSCODE_DEB_FILE}"

echo "Installing/Updating Google SDK..."
echo "deb [signed-by=/usr/share/keyrings/cloud.google.gpg] http://packages.cloud.google.com/apt cloud-sdk main" | sudo tee -a /etc/apt/sources.list.d/google-cloud-sdk.list
sudo apt-get install apt-transport-https ca-certificates gnupg
curl https://packages.cloud.google.com/apt/doc/apt-key.gpg | sudo apt-key --keyring /usr/share/keyrings/cloud.google.gpg add -
sudo apt-get update && sudo apt-get -y install google-cloud-sdk

echo "Installing Docker..."
sudo apt-get -y install apt-transport-https ca-certificates software-properties-common gnupg2
curl -fsSL https://download.docker.com/linux/debian/gpg | sudo apt-key add -
sudo apt-key fingerprint 0EBFCD88
sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/debian $(lsb_release -cs) stable"
sudo apt-get update
sudo apt-get -y install docker-ce

echo "Adding user to Docker group..."
sudo usermod -a -G docker ${USER}
sudo systemctl restart docker
newgrp docker

echo "Creating local bin dir..."
mkdir -p "${HOME}/bin"

BASH_ALIASES="${HOME}/.bash_aliases"
echo "Creating ${BASH_ALIASES}..."
cat <<EOF > "${BASH_ALIASES}"
PATH="$HOME/bin:$PATH"
EOF

echo "Sourcing ${BASH_ALIASES}..."
. "${BASH_ALIASES}"
