data "azurerm_public_ip" "pip" {
  for_each =   var.nic
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_subnet" "subnet" {
    for_each = var.nic
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group_name
}

resource "azurerm_network_interface" "nic" {
  for_each            = var.nic
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "ip_configuration" {
      for_each = each.value.ip_configuration

  content {
    public_ip_address_id          = data.azurerm_public_ip.pip[each.key].id
    name                          = ip_configuration.value.ip_configuration_name
    subnet_id                     = data.azurerm_subnet.subnet[each.key].id
    private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
  }

}
}