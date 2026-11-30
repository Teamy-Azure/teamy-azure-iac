resource "kubernetes_ingress_v1" "frontend_http" {
  metadata {
    name = "bull-run-http"
    namespace = data.kubernetes_namespace_v1.this.metadata[0].name
    annotations = {
      "traefik.ingress.kubernetes.io/router.entrypoints" = "web"
      "traefik.ingress.kubernetes.io/router.middlewares" = "raddest-website-https-redirect@kubernetescrd"
    }
  }
  spec {
    ingress_class_name = "traefik"
    rule {
      host = "raddest.ca"
      http {
        path {
          path = "/bull-run"
          path_type = "Exact"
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
  depends_on = [kubernetes_manifest.https_redirect]
}
