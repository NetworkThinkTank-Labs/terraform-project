# Terraform Project - Proxmox VE Automation

Infrastructure as Code for provisioning VMs on Proxmox VE using Terraform and Ansible.

## Infrastructure
- Proxmox Host: 10.10.20.252
- Network: vmbr0 (10.10.20.0/24)
- Storage: local-lvm (~352GB)
- ISOs: Ubuntu 24.04.4 LTS, Windows 11 25H2

## VMs Provisioned
- ubuntu-server-1 (VMID 300) - 2 CPU, 2GB RAM, 32GB disk
- ubuntu-server-2 (VMID 301) - 2 CPU, 2GB RAM, 32GB disk

## Quick Start
1. Install Terraform and configure Proxmox API token
2. Edit terraform.tfvars with your credentials
3. terraform init
4. terraform plan
5. terraform apply
6. Run Ansible: cd ansible && ansible-playbook playbooks/post-provision.yml

## Author
NetworkThinkTank Labs
