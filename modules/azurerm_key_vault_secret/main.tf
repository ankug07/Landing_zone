data "azurerm_key_vault" "kv" {
  for_each = var.kv
  name                = each.value.key_vault_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_key_vault_secret" "username" {
  for_each     = var.kv
  name         = each.value.secret_name
  value        = each.value.value
  key_vault_id = data.azurerm_key_vault.kv[each.key].id
}
