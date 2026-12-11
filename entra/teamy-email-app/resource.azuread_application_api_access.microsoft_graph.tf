resource "azuread_application_api_access" "microsoft_graph" {
  application_id = azuread_application_registration.main.id
  api_client_id  = data.azuread_service_principal.microsoft_graph.client_id
  scope_ids = [
    data.azuread_service_principal.microsoft_graph.oauth2_permission_scope_ids["Mail.Read"],
    data.azuread_service_principal.microsoft_graph.oauth2_permission_scope_ids["offline_access"],
  ]
}
