data "azurerm_dns_zone" "main" {
  name                = "raddest.ca"
  resource_group_name = "Personal.Workload.Raddest.RG"
}
