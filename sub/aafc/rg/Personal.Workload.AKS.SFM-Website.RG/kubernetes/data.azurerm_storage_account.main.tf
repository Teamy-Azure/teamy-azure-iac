data "azurerm_storage_account" "main" {
  name = "sfmwebsiteprod"
  resource_group_name = "Personal.Workload.AKS.SFM-Website.RG"
}
