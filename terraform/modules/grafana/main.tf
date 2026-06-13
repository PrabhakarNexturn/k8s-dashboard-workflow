resource "helm_release" "grafana" {
  name             = var.release_name
  repository       = "https://grafana.github.io/helm-charts"
  chart            = "grafana"
  namespace        = var.namespace
  create_namespace = true

  dynamic "values" {
    for_each = var.values_file != "" ? [1] : []
    content {
      values = [file(var.values_file)]
    }
  }

  set {
    name  = "adminPassword"
    value = var.admin_password
  }
}

resource "kubernetes_config_map" "dashboards" {
  for_each = var.dashboards

  metadata {
    name      = replace(each.key, "/", "-")
    namespace = var.namespace
  }

  data = {
    dashboard = file(each.value)
  }
}
