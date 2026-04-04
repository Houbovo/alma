#!/bin/bash

export ANSIBLE_HOST_KEY_CHECKING=False

sudo apt update
sudo apt-get update && sudo apt-get install -y gnupg software-properties-common
wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null
gpg --no-default-keyring --keyring /usr/share/keyrings/hashicorp-archive-keyring.gpg --fingerprint
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update
sudo apt install -y terraform ansible-core
echo -e "\n"
read -p "💡 Enter your public SSH key (e.g. ssh-ed25519 AAAAC3Nz...): " public_ssh_key
read -p "💡 API URL of PVE (e.g. https://192.168.0.245:8006/api2/json): " pm_api_url
read -p "💡 Admin user on your PVE (e.g. root): " pm_user
read -s -p "💡 Password of that user (not visible during typing): " pm_password

sed -i "s|public_ssh_key_placeholder|$public_ssh_key|" variables.tf

echo -e "pm_api_url  = \"${pm_api_url}\"\n\
pm_user     = \"${pm_user}@pam\"\n\
pm_password = \"${pm_password}\"\n" > terraform.tfvars
echo -e "\n"

terraform init

terraform apply

read -s -p "💡 Password for DB admin user (not visible during typing): " rd_admin_password
echo -e "\n"
read -s -p "💡 Password for DB application user (not visible during typing): " rd_app_password
echo -e "\n"

mkdir -p group_vars/all
echo -e "admin_ssh_key: \"${public_ssh_key}\"\n\
rd_admin_password: ${rd_admin_password}\n\
rd_app_password: ${rd_app_password}\n" > group_vars/all/vault.yml
echo -e "\n"

echo -e "💡 Now it will ask you for ansible vault password (you will use it later)\n"
ansible-vault encrypt group_vars/all/vault.yml

echo -e "Waiting some time to finish cloud-init...\n"
sleep 120

terraform output -raw ansible_inventory_grouped > inventory.yaml

echo -e "💡 And now it's time to enter your vault password\n"
ansible-playbook -i inventory.yaml playbook.yaml --ask-vault-pass

echo -e "\n\n\nIf everything went well, your environment is ready now!\n\n\n"