data "azurerm_storage_container" "webcontent" {
  name               = "webcontent"
  storage_account_id = "/subscriptions/6cb7032f-2437-4f5e-91e8-676cb67e5444/resourceGroups/Personal.Workload.Raddest.RG/providers/Microsoft.Storage/storageAccounts/personalraddestwebsite"
}
