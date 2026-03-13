# TP Ansible — Déploiement Apache2 & Jenkins sur AWS

Projet Terraform + Ansible pour provisionner automatiquement une infrastructure AWS et déployer Apache2 sur 2 instances EC2 ainsi que Jenkins sur l'instance web1.



## Prérequis

### Outils à installer

```bash
# Ansible
sudo apt update
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt install -y ansible

# Terraform
sudo apt install -y terraform

# AWS CLI
sudo apt install -y awscli

# jq (pour le script d'inventaire dynamique)
sudo apt install -y jq
```

### Credentials AWS

```bash
aws configure
# AWS Access Key ID
# AWS Secret Access Key
# Region : ap-south-1
```

### Clé SSH

```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/tp-terraform-key
```

## Déploiement

### Commandes disponibles

```bash
make all         # Terraform + mise à jour inventaire + Apache2
make jenkins     # Installe Jenkins sur web1 uniquement
make destroy     # Détruit toute l'infra AWS
make redeploy    # Destroy + all
```

### Flow complet

```bash
# 1. Provisionner l'infra + déployer Apache2
make all

# 2. Installer Jenkins sur web1
make jenkins
```

Récupère le mot de passe initial Jenkins :

```bash
ssh -i ~/.ssh/tp-terraform-key ubuntu@<IP_WEB1>
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
```

### Tester la connectivité

```bash
ansible -i ansible/inventory.ini webservers -m ping
```

## Destruction de l'infra

```bash
make destroy
```

> Après un `destroy` + `make all`, les IPs changent. Le script `update_inventory.sh` les met à jour automatiquement.
