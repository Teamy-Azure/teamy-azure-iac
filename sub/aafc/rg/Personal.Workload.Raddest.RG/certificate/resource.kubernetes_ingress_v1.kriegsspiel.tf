resource "kubernetes_ingress_v1" "kriegsspiel" {
  metadata {
    name      = "kriegsspiel"
    namespace = data.kubernetes_namespace_v1.this.metadata[0].name
    annotations = {
      "cert-manager.io/issuer"                           = local.issuer_name
      "traefik.ingress.kubernetes.io/router.entrypoints" = "websecure"
      "traefik.ingress.kubernetes.io/router.tls"         = "true"
    }
  }
  spec {
    ingress_class_name = "traefik"
    tls {
      hosts       = ["kriegsspiel.raddest.ca"]
      secret_name = "kriegsspiel-raddest-ca-tls"
    }
    rule {
      host = "kriegsspiel.raddest.ca"
      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = "frontend"
              port { number = 80 }
            }
          }
        }
      }
    }
  }
  depends_on = [kubernetes_manifest.issuer]
}
