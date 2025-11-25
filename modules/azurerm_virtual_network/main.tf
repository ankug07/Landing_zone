resource "azurerm_virtual_network" "virtual_network" {
  for_each            = var.vnet_001
  name                = each.value.vnet_name
  location            = each.value.vnet_location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space

  dynamic "subnet" {
    for_each = each.value.subnet
    content {
      name = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
    }
    
  }
}