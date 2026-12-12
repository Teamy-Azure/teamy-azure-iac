data "azurerm_key_vault" "retained" {
  name = "teamygithubreadmestats"
  resource_group_name = "Personal.Workload.AKS.GitHub-README-Stats.RG"
}
