variable "proxmox_api_url" {
  description = "Proxmox API URL"
  type        = string
  default     = "https://10.10.20.252:8006/api2/json"
}

variable "proxmox_api_token_id" {
  description = "Proxmox API Token ID"
  type        = string
}

variable "proxmox_api_token_secret" {
  description = "Proxmox API Token Secret"
  type        = string
  sensitive   = true
}

variable "proxmox_node" {
  description = "Proxmox node name"
  type        = string
  default     = "pve"
}

variable "vm_storage" {
  description = "Storage for VM disks"
  type        = string
  default     = "local-lvm"
}

variable "iso_storage" {
  description = "Storage for ISO files"
  type        = string
  default     = "local"
}

variable "network_bridge" {
  description = "Network bridge"
  type        = string
  default     = "vmbr0"
}

variable "network_gateway" {
  description = "Network gateway"
  type        = string
  default     = "10.10.20.1"
}

variable "network_subnet" {
  description = "Network subnet CIDR"
  type        = string
  default     = "24"
}

variable "ubuntu_iso" {
  description = "Ubuntu ISO file name"
  type        = string
  default     = "local:iso/ubuntu-24.04.4-live-server-amd64.iso"
}
