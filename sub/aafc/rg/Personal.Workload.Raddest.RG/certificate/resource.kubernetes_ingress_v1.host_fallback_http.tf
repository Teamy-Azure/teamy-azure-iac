resource "kubernetes_ingress_v1" "host_fallback_http" {
  metadata {
    name = "host-fallback-http"
    namespace = data.kubernetes_namespace_v1.this.metadata[0].name
    annotations = {
      "traefik.ingress.kubernetes.io/router.entrypoints" = "web"
    }
  }
  spec {
    ingress_class_name = "traefik"
    rule {
      host = "raddest.ca"
      http {
        path {
          path = "/"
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
}
