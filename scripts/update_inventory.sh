#!/bin/bash

# Récupérer les IPs depuis l'output Terraform
cd terraform
WEB1_IP=$(terraform output -json ec2_public_ips | jq -r '.[0]')
WEB2_IP=$(terraform output -json ec2_public_ips | jq -r '.[1]')
cd ..

echo "web1 IP: $WEB1_IP"
echo "web2 IP: $WEB2_IP"

# Mettre à jour l'inventaire
cat > ansible/inventory.ini << EOF
[webservers]
web1 ansible_host=$WEB1_IP
web2 ansible_host=$WEB2_IP

[webservers:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=~/.ssh/tp-terraform-key
ansible_ssh_common_args='-o StrictHostKeyChecking=no'
ansible_python_interpreter=/usr/bin/python3.12
EOF

echo "Inventaire mis à jour !"