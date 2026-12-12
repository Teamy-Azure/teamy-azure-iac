data "azurerm_dns_zone" "this" {
  name = "superfactorymanager.ca"
  resource_group_name = "Personal.Workload.AKS.SFM-Website.RG"
}
