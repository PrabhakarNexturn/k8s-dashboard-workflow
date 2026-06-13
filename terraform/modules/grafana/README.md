# Grafana module

Deploys Grafana via Helm and optional dashboard `ConfigMap`s.

Variables:
- `release_name`, `namespace`, `admin_password`, `values_file`, `dashboards` (map name->file path)

Example:

module "grafana" {
  source       = "../../modules/grafana"
  dashboards   = { "sample-dashboard" = "./dashboards/sample.json" }
}
