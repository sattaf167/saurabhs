sibhu = {
  rg1 = {
    rg_name     = "saurabh"
    rg_location = "centralindia"
  }
}
siva = {
  vnet1 = {
    vnet_name     = "frontvmvnet"
    rg_name       = "saurabh"
    rg_location   = "centralindia"
    address_space = ["10.0.0.0/16"]
  }
}
jiva = {
  sbn1 = {
    subnet_name      = "frontvmsubnet"
    address_prefixes = ["10.0.2.0/24"]
    vnet_name        = "frontvmvnet"
    rg_name          = "saurabh"
  }
}
kivi = {
  nic1 = {
    nic_name    = "frontvmnic"
    rg_location = "centralindia"
    rg_name     = "saurabh"
    subnet_id   = "/subscriptions/80217434-ec3b-4237-9fd0-656182852097/resourceGroups/saurabh/providers/Microsoft.Network/virtualNetworks/frontvmvnet/subnets/frontvmsubnet"

  }
}
tvf = {
  vm1 = {
    vm_name               = "frontvm2"
    rg_name               = "saurabh"
    rg_location           = "centralindia"
    network_interface_ids = "/subscriptions/80217434-ec3b-4237-9fd0-656182852097/resourceGroups/saurabh/providers/Microsoft.Network/networkInterfaces/frontvmnic"
  }
}
tina = {
  key1 = {
    key_name                    = "vmkeyf"
    rg_name                     = "saurabh"
    rg_location                 = "centralindia"
    enabled_for_disk_encryption = true
    tenant_id                   = "f2405386-e6c7-4284-ba5e-a92e5b5f1674"
    object_id ="saurabhs1960_outlook.com#EXT#@saurabhs1960outlook.onmicrosoft.com"
    soft_delete_retention_days  = 7
    purge_protection_enabled    = false
    sku_name                    = "standard"
  }
}