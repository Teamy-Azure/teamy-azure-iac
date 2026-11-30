variable "kube_config_path" {
  description = "Explicit private kubeconfig path whose Personal-AKS context resolves to the intended Personal cluster."
  type = string
  validation {
    condition = length(trimspace(var.kube_config_path)) > 0
    error_message = "Supply a nonempty private kubeconfig path for Personal-AKS."
  }
}
