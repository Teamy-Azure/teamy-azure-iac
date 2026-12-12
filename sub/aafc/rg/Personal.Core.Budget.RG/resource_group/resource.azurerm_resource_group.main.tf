resource "azurerm_resource_group" "main" {
  name     = "Personal.Core.Budget.RG"
  location = "canadacentral"

  tags = {
    partition  = "Personal"
    managed_by = "Terraform"
    purpose    = "Subscription budget alerts"
  }

  lifecycle {
    prevent_destroy = true
  }
}
