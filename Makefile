.PHONY: all infra update_inventory ansible jenkins destroy redeploy

all: infra update_inventory ansible

infra:
	cd terraform && terraform init && terraform apply -auto-approve

update_inventory:
	bash scripts/update_inventory.sh

ansible:
	cd ansible && ansible-playbook -i inventory.ini playbook.yml --tags apache2

jenkins:
	cd ansible && ansible-playbook -i inventory.ini playbook.yml --tags jenkins

destroy:
	cd terraform && terraform destroy -auto-approve

redeploy: destroy all