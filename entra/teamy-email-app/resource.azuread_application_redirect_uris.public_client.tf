resource "azuread_application_redirect_uris" "public_client" {
  application_id = azuread_application_registration.main.id
  type           = "PublicClient"
  redirect_uris = [
    "http://localhost",
  ]
}
