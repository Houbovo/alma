output "ansible_inventory_grouped" {
  value = yamlencode({
    for role in distinct([
      for vm in var.virtual_machines : vm.role
    ]) :
    role => {
      hosts = {
        for name, vm in var.virtual_machines :
        name => {
          ansible_host = vm.vm_ip
          ansible_user = "ubuntu"
        } if vm.role == role
      }
    }
  })
}
