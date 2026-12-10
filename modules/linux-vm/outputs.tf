output "vm_name" {
  value = vsphere_virtual_machine.vm.name
}

output "vm_id" {
  value = vsphere_virtual_machine.vm.id
}

output "default_ip_address" {
  value = vsphere_virtual_machine.vm.default_ip_address
}
