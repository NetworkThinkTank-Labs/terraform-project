# Proxmox Connection Settings
proxmox_api_url          = "https://10.10.20.252:8006/api2/json"
proxmox_api_token_id     = "terraform@pam!terraform-token"
proxmox_api_token_secret = "REPLACE_WITH_TOKEN_SECRET"

# Proxmox Node
proxmox_node = "pve"

# Storage
vm_storage   = "local-lvm"
iso_storage  = "local"

# Network
network_bridge  = "vmbr0"
network_gateway = "10.10.20.1"
network_subnet  = "24"

# ISO
ubuntu_iso = "local:iso/ubuntu-24.04.4-live-server-amd64.iso"
