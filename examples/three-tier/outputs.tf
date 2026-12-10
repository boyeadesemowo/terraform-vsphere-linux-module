output "vm_details" {
  value = {
    for name, vm in module.linux_vm : name => {
      id = vm.vm_id
      ip = vm.default_ip_address
    }
  }
}
