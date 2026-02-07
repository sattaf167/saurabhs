resource "azurerm_resource_group" "rg" {
  for_each = var.sibhu
  name     = each.value.rg_name
  location = each.value.rg_location
}
resource "azurerm_virtual_network" "vnet" {
  depends_on          = [azurerm_resource_group.rg]
  for_each            = var.siva
  name                = each.value.vnet_name
  address_space       = each.value.address_space
  location            = each.value.rg_location
  resource_group_name = each.value.rg_name
}
resource "azurerm_subnet" "sbn" {
  depends_on           = [azurerm_virtual_network.vnet]
  for_each             = var.jiva
  name                 = each.value.subnet_name
  resource_group_name  = each.value.rg_name
  virtual_network_name = each.value.vnet_name
  address_prefixes     = each.value.address_prefixes
}
resource "azurerm_network_interface" "nics" {
  depends_on          = [azurerm_subnet.sbn]
  for_each            = var.kivi
  name                = each.value.nic_name
  location            = each.value.rg_location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = each.value.subnet_id
    private_ip_address_allocation = "Dynamic"
  }
}
resource "azurerm_linux_virtual_machine" "vm" {
  depends_on          = [azurerm_resource_group.rg, azurerm_network_interface.nics]
  for_each            = var.tvf
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.rg_location
  size                = "Standard_F2"
  admin_username      = "adminuser"
  admin_password      = "password@123"
  network_interface_ids = [
    each.value.network_interface_ids,
  ]

  disable_password_authentication = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
resource "azurerm_key_vault" "kv" {
  for_each                    = var.tina
  name                        = each.value.key_name
  location                    = each.value.rg_location
  resource_group_name         = each.value.rg_name
  enabled_for_disk_encryption = each.value.enabled_for_disk_encryption
  tenant_id                   = each.value.tenant_id
  soft_delete_retention_days  = each.value.soft_delete_retention_days
  purge_protection_enabled    = each.value.purge_protection_enabled
  sku_name                    = each.value.sku_name

  access_policy {
    tenant_id = each.value.tenant_id
    object_id = each.value.object_id

    key_permissions = [
      "Get",
    ]

    secret_permissions = [
      "Get",
    ]

    storage_permissions = [
      "Get",
    ]
  }
}