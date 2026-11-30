resource "kubernetes_deployment_v1" "frontend" {
  metadata {
    name = "frontend"
    namespace = kubernetes_namespace_v1.this.metadata[0].name
    labels = { app = "raddest-website" }
  }
  spec {
    replicas = 1
    selector { match_labels = { app = "raddest-website" } }
    template {
      metadata {
        labels = { app = "raddest-website" }
        annotations = {
          "nginx-config-sha256" = sha256(kubernetes_config_map_v1.nginx_conf.data["default.conf"])
        }
      }
      spec {
        node_selector = { "kubernetes.io/os" = "linux" }
        container {
          name = "nginx"
          image = "nginx:stable-alpine@sha256:970364228b1e4f932abc22d321932816782cca8a20b85a77552a7cfe9acfb3b5"
          port { container_port = 80 }
          resources {
            requests = { cpu = "100m", memory = "50Mi" }
            limits = { cpu = "500m", memory = "512Mi" }
          }
          readiness_probe {
            http_get {
              path = "/bull-run"
              port = 80
            }
            initial_delay_seconds = 5
          }
          volume_mount {
            name = "webcontent"
            mount_path = "/usr/share/nginx/html"
            read_only = true
          }
          volume_mount {
            name = "nginx-conf"
            mount_path = "/etc/nginx/conf.d/default.conf"
            sub_path = "default.conf"
            read_only = true
          }
        }
        volume {
          name = "webcontent"
          csi {
            driver = "blob.csi.azure.com"
            read_only = true
            volume_attributes = {
              containerName = "webcontent"
              storageAccount = data.azurerm_storage_account.main.name
              secretName = kubernetes_secret_v1.storage.metadata[0].name
              secretNamespace = kubernetes_namespace_v1.this.metadata[0].name
              protocol = "fuse2"
              mountOptions = "-o allow_other --disable-kernel-cache=true --file-cache-timeout=0 --attr-cache-timeout=0"
            }
          }
        }
        volume {
          name = "nginx-conf"
          config_map { name = kubernetes_config_map_v1.nginx_conf.metadata[0].name }
        }
      }
    }
  }
}
