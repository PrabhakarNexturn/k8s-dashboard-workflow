variable "kubeconfig_path" { type = string }
variable "namespace" { type = string default = "monitoring" }

provider "kubernetes" {
  config_path = var.kubeconfig_path
}

provider "helm" {
  kubernetes {
    config_path = var.kubeconfig_path
  }
}

resource "helm_release" "grafana" {
  name       = "grafana"
  repository = "https://grafana.github.io/helm-charts"
  chart      = "grafana"
  namespace  = var.namespace
  create_namespace = true

  values = [file("../../../../charts/grafana-values.yaml")]
}

resource "kubernetes_config_map" "dashboards" {
  for_each = { for f in fileset("../../../../k8s/dashboards", "*.json") : f => f }

  metadata {
    name      = replace(each.key, "/", "-")
    namespace = var.namespace
  }

  data = {
    dashboard = file("../../../../k8s/dashboards/${each.value}")
  }
}
