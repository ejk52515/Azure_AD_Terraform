output "vm_private_ip" {
  description = "Private IP of the domain controller (no public IP by design)."
  value       = azurerm_network_interface.main.private_ip_address
}

output "vm_name" {
  description = "VM name — use this when connecting via Bastion in the portal."
  value       = azurerm_windows_virtual_machine.main.name
}

output "bastion_name" {
  description = "Bastion host — connect through this (Portal > VM > Connect > Bastion)."
  value       = azurerm_bastion_host.main.name
}

output "domain_name" {
  description = "Active Directory forest/domain FQDN."
  value       = var.domain_name
}

output "admin_login" {
  description = "Login format after AD promotion."
  value       = "${var.domain_netbios}\\${var.admin_username}"
}

output "key_vault_name" {
  description = "Key Vault holding the VM and DSRM secrets."
  value       = azurerm_key_vault.main.name
}

output "vm_identity_principal_id" {
  description = "VM managed identity principal ID (granted Key Vault Secrets User)."
  value       = azurerm_windows_virtual_machine.main.identity[0].principal_id
}