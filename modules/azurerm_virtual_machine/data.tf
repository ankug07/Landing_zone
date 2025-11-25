data "azurerm_key_vault" "kv" {
   for_each = var.vm
  name                = each.value.kv_name
  resource_group_name = each.value.resource_group_name
}


# data "azurerm_key_vault_secret" "kv_sectret" {
#    for_each = var.vm
#   name         = each.value.secret_name
#   key_vault_id = data.azurerm_key_vault.kv[each.key].id
# }

data "azurerm_network_interface" "nic" {
   for_each = var.vm
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}
