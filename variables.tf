variable "pm_api_url" {}
variable "pm_user" {}
variable "pm_password" {}

variable "vm_template" {
  default = "ubuntu-2404-agent-template"
}

variable "ssh_key" {
  description = "The public SSH key to install on new VMs."
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN2yLM8E8oVlgnOvS856MeLZ474WmLY1EX8icLySOyaY"
}

variable "gateway" {
  default = "192.168.0.1"
}

variable "virtual_machines" {
  default = {
    lb = {
      vm_ip      = "192.168.0.10"
      role       = "lb"
      target_node = "homeserver"
      cores      = 1
      memory     = 2048
      hdd_size   = 10
    }

    web1 = {
      vm_ip      = "192.168.0.11"
      role       = "web"
      target_node = "homeserver"
      cores      = 1
      memory     = 2048
      hdd_size   = 10
    }

    web2 = {
      vm_ip      = "192.168.0.12"
      role       = "web"
      target_node = "homeserver"
      cores      = 1
      memory     = 2048
      hdd_size   = 10
    }

    db = {
      vm_ip      = "192.168.0.13"
      role       = "db"
      target_node = "homeserver"
      cores      = 1
      memory     = 2048
      hdd_size   = 10
    }
  }
}
