module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rg_001 = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_virtual_network"
  vnet_001   = var.vnets

}

module "public_ip" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_public_ip"
  pip    = var.pip_01
}

module "key_vault" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_key_vault"
  key_vault = var.kv
}

# module "kv_sectret" {
#   depends_on = [ module.key_vault ]
#   source     = "../../modules/azurerm_key_vault_secret"
#   kv = var.secret
# }

module "network_interface_id" {
  depends_on = [ module.public_ip, module.virtual_network ]
  source = "../../modules/azurerm_network_interface"
  nic = var.nics
}

module "vm" {
  depends_on = [ module.network_interface_id ]
  source = "../../modules/azurerm_virtual_machine"
  vm = var.vms
}