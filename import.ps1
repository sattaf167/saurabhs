terraform init

# terraform import 'azurerm_resource_group.rg["sibhu"]' "/subscriptions/80217434-ec3b-4237-9fd0-656182852097/resourceGroups/saurabh"
terraform import 'azurerm_resource_group.rg[\"rg1\"]' "/subscriptions/80217434-ec3b-4237-9fd0-656182852097/resourceGroups/saurabh"

terraform state list