resource "azurerm_resource_group" "main" {
  name     = "Personal.Workload.Raddest.RG"
  location = "canadacentral"

  tags = {
    partition  = "Personal"
    managed_by = "Terraform"
    purpose    = "Raddest DNS and website"
  }

  lifecycle {
    prevent_destroy = true
  }
}
