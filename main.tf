resource "proxmox_vm_qemu" "vm" {
  for_each = var.virtual_machines

  name               = each.key
  target_node        = each.value.target_node
  start_at_node_boot = true
  clone              = var.vm_template

  cpu {
    cores = each.value.cores
    type  = "x86-64-v2-AES"
  }
  memory = each.value.memory

  scsihw = "virtio-scsi-single"

  disk {
    slot    = "scsi0"
    size    = "${each.value.hdd_size}G"
    type    = "disk"
    storage = "local-lvm"
  }

  disk {
    slot    = "ide0"
    type    = "cloudinit"
    storage = "local-lvm"
  }

  network {
    id     = 0
    model  = "virtio"
    bridge = "vmbr0"
  }

  os_type    = "cloud-init"
  ciuser     = "ubuntu"
  sshkeys    = var.ssh_key
  ipconfig0  = "ip=${each.value.vm_ip}/24,gw=${var.gateway}"
  full_clone = true
  agent      = 1
  boot       = "order=scsi0"
  
  serial {
    id   = 0
    type = "socket"
  }

  vga {
    type = "serial0"
  }
}

