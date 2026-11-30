resource "kubernetes_namespace_v1" "this" {
  metadata {
    name = "raddest-website"
    labels = { "app.kubernetes.io/name" = "raddest-website" }
  }
}
