output "release_name" {
  value = helm_release.grafana.name
}

output "namespace" {
  value = var.namespace
}
