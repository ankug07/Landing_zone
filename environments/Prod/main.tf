# module "resource_group" {
#   source                  = "../modules/azurerm_resource_group"
#   resource_group_name     = "rg_ankit"
#   resource_group_location = "centralindia"
# }

# module "resource_group1" {
#   source                  = "../modules/azurerm_resource_group"
#   resource_group_name     = "rg_ankit1"
#   resource_group_location = "centralindia"
# }

# module "virtual_network" {
#   depends_on = [module.resource_group]
#   source     = "../modules/azurerm_virtual_network"

#   virtual_network_name     = "test_vnet"
#   virtual_network_location = "centralindia"
#   resource_group_name      = "rg_ankit"
#   address_space            = ["10.0.0.0/16"]
# }

# module "frontend_subnet" {
#   depends_on = [module.virtual_network]
#   source     = "../modules/azurerm_subnet"

#   resource_group_name  = "rg_ankit"
#   virtual_network_name = "test_vnet"
#   subnet_name          = "frontend-subnet"
#   address_prefixes     = ["10.0.1.0/24"]
# }

# module "backend_subnet" {
#   depends_on = [module.virtual_network]
#   source     = "../modules/azurerm_subnet"

#   resource_group_name  = "rg_ankit"
#   virtual_network_name = "test_vnet"
#   subnet_name          = "backend-subnet"
#   address_prefixes     = ["10.0.2.0/24"]
# }

# module "public_ip_frontend" {
#   source              = "../modules/azurerm_public_ip"
#   public_ip_name      = "pip-todoapp-frontend"
#   resource_group_name = "rg_ankit"
#   location            = "centralindia"
#   allocation_method   = "Static"
# }

# module "frontend_vm2" {
#   depends_on = [module.frontend_subnet, module.key_vault, module.vm_username, module.vm_password, module.public_ip_frontend]
#   source     = "../modules/azurerm_virtual_machine"

#   resource_group_name  = "rg_ankit"
#   location             = "centralindia"
#   vm_name              = "vm-frontend2"
#   vm_size              = "Standard_B1s"
#   admin_username       = "devopsadmin"
#   image_publisher      = "Canonical"
#   image_offer          = "0001-com-ubuntu-server-focal"
#   image_sku            = "20_04-lts"
#   image_version        = "latest"
#   nic_name             = "nic-vm-frontend2"
#   frontend_ip_name     = "pip-todoapp-frontend"
#   vnet_name            = "test_vnet"
#   frontend_subnet_name = "frontend-subnet"
#   key_vault_name       = "test_vault"
#   username_secret_name = "vm-username"
#   password_secret_name = "vm-password"
# }

# module "key_vault" {
#   source              = "../modules/azurerm_key_vault"
#   key_vault_name      = "test_vault"
#   location            = "centralindia"
#   resource_group_name = "rg_ankit"
# }

# module "vm_password" {
#   source              = "../modules/azurerm_key_vault_secret"
#   depends_on          = [module.key_vault]
#   key_vault_name      = "test_vault"
#   resource_group_name = "rg_ankit"
#   secret_name         = "vm-password"
#   secret_value        = "P@ssw01rd@123"
# }

# module "vm_username" {
#   source              = "../modules/azurerm_key_vault_secret"
#   depends_on          = [module.key_vault]
#   key_vault_name      = "test_vault"
#   resource_group_name = "rg_ankit"
#   secret_name         = "vm-username"
#   secret_value        = "devopsadmin"
# }

