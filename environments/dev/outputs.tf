output "vnet_id" {
  value = module.network.vnet_id
}

output "subnet_id" {
  value = module.network.subnet_id
}

output "nsg_id" {
  value = module.security.nsg_id
}

output "storage_account_id" {
  value = module.storage.storage_account_id
}

output "workspace_id" {
  value = module.monitoring.workspace_id
}

output "vm_id" {
  value = module.vm.vm_id
}
