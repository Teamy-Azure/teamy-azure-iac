resource "azurerm_role_assignment" "operator_secrets_officer" {
  scope                = azurerm_key_vault.this.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = "69a5068e-fbdb-4fd4-b31c-6c4917f30551"
}
