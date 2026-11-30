resource "azurerm_storage_account" "main" {
  name                            = "personalraddestwebsite"
  resource_group_name             = data.azurerm_resource_group.main.name
  location                        = "canadacentral"
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  min_tls_version                 = "TLS1_2"
  shared_access_key_enabled       = true
  allow_nested_items_to_be_public = false

  tags = {
    partition  = "Personal"
    managed_by = "Terraform"
    purpose    = "Raddest website"
  }

  lifecycle {
    prevent_destroy = true
  }
}
