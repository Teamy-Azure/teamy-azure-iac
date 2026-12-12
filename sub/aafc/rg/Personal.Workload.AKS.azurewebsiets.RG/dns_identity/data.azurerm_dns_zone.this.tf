data "azurerm_dns_zone" "this" {
  name = "azurewebsiets.net"
  resource_group_name = "Personal.Workload.AKS.azurewebsiets.RG"
}
