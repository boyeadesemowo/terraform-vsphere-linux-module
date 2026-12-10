variable "vm_name" {
  type = string
}

variable "template_name" {
  type = string
}

variable "datacenter_name" {
  type = string
}

variable "datastore_name" {
  type = string
}

variable "resource_pool_name" {
  type = string
}

variable "network_name" {
  type = string
}

variable "num_cpus" {
  type = number
}

variable "memory_mb" {
  type = number
}

variable "ipv4_address" {
  type = string
}

variable "ipv4_netmask" {
  type    = number
  default = 24
}

variable "ipv4_gateway" {
  type = string
}

variable "dns_servers" {
  type = list(string)
}

variable "domain" {
  type    = string
  default = "homelab.local"
}

variable "environment" {
  type = string
}

variable "server_role" {
  type = string
}

variable "extra_disk_gb" {
  type    = number
  default = 0
}

variable "efi_secure_boot_enabled" {
  type    = bool
  default = false
}
