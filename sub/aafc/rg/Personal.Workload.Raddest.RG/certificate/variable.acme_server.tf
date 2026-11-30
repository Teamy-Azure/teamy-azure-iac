variable "acme_server" {
  description = "Use staging for certificate checks; select production deliberately once raddest.ca HTTP01 traffic reaches Personal Traefik."
  type = string
  default = "https://acme-staging-v02.api.letsencrypt.org/directory"
  validation {
    condition = contains(["https://acme-staging-v02.api.letsencrypt.org/directory", "https://acme-v02.api.letsencrypt.org/directory"], var.acme_server)
    error_message = "Choose the Let's Encrypt staging or production ACME directory."
  }
}
