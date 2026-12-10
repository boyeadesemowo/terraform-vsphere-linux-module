module "linux_vm" {
  for_each = var.servers
  source   = "../../modules/linux-vm"

  vm_name                 = each.key
  template_name           = var.template_name
  datacenter_name         = var.datacenter_name
  datastore_name          = var.datastore_name
  resource_pool_name      = var.resource_pool_name
  network_name            = var.network_name
  num_cpus                = each.value.num_cpus
  memory_mb               = each.value.memory_mb
  ipv4_address            = each.value.ipv4_address
  ipv4_gateway            = var.ipv4_gateway
  dns_servers             = var.dns_servers
  domain                  = var.domain
  environment             = var.environment
  server_role             = each.value.server_role
  extra_disk_gb           = each.value.extra_disk_gb
  efi_secure_boot_enabled = var.efi_secure_boot_enabled
}
