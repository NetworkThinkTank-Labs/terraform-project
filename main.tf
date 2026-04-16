resource "proxmox_vm_qemu" "ubuntu-server-1" {
  name        = "ubuntu-server-1"
  target_node = var.proxmox_node
  vmid        = 300
  desc        = "Ubuntu 24.04 Server - Terraform Managed"

  clone    = ""
  iso      = var.ubuntu_iso
  os_type  = "l26"
  qemu_os  = "l26"
  boot     = "order=scsi0;ide2;net0"
  bootdisk = "scsi0"
  agent    = 0
  onboot   = true

  cores    = 2
  sockets  = 1
  cpu_type = "host"
  memory   = 2048
  balloon  = 1024

  scsihw = "virtio-scsi-single"

  disks {
    scsi {
      scsi0 {
        disk {
          size    = "32G"
          storage = var.vm_storage
          format  = "raw"
        }
      }
    }
    ide {
      ide2 {
        cdrom {
          iso = var.ubuntu_iso
        }
      }
    }
  }

  network {
    id     = 0
    model  = "virtio"
    bridge = var.network_bridge
  }

  lifecycle {
    ignore_changes = [
      network,
      desc,
      boot,
    ]
  }
}

resource "proxmox_vm_qemu" "ubuntu-server-2" {
  name        = "ubuntu-server-2"
  target_node = var.proxmox_node
  vmid        = 301
  desc        = "Ubuntu 24.04 Server 2 - Terraform Managed"

  clone    = ""
  iso      = var.ubuntu_iso
  os_type  = "l26"
  qemu_os  = "l26"
  boot     = "order=scsi0;ide2;net0"
  bootdisk = "scsi0"
  agent    = 0
  onboot   = true

  cores    = 2
  sockets  = 1
  cpu_type = "host"
  memory   = 2048
  balloon  = 1024

  scsihw = "virtio-scsi-single"

  disks {
    scsi {
      scsi0 {
        disk {
          size    = "32G"
          storage = var.vm_storage
          format  = "raw"
        }
      }
    }
    ide {
      ide2 {
        cdrom {
          iso = var.ubuntu_iso
        }
      }
    }
  }

  network {
    id     = 0
    model  = "virtio"
    bridge = var.network_bridge
  }

  lifecycle {
    ignore_changes = [
      network,
      desc,
      boot,
    ]
  }
}
