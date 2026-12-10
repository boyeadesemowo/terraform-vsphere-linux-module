variable "datacenter_name" {
  type = string
}

variable "template_name" {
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

variable "ipv4_gateway" {
  type = string
}

variable "dns_servers" {
  type = list(string)
}

variable "domain" {
  type = string
}

variable "environment" {
  type = string
}

variable "servers" {
  type = map(object({
    num_cpus      = number
    memory_mb     = number
    ipv4_address  = string
    server_role   = string
    extra_disk_gb = number
  }))
}

variable "efi_secure_boot_enabled" {
  type    = bool
  default = false
}
