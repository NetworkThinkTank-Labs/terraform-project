output "vm_ids" {
  description = "IDs of created VMs"
  value = {
    ubuntu_server_1 = proxmox_vm_qemu.ubuntu-server-1.vmid
    ubuntu_server_2 = proxmox_vm_qemu.ubuntu-server-2.vmid
  }
}

output "vm_names" {
  description = "Names of created VMs"
  value = {
    ubuntu_server_1 = proxmox_vm_qemu.ubuntu-server-1.name
    ubuntu_server_2 = proxmox_vm_qemu.ubuntu-server-2.name
  }
}
