variable "release_name" {
  type    = string
  default = "grafana"
}

variable "namespace" {
  type    = string
  default = "monitoring"
}

variable "admin_password" {
  type    = string
  default = "admin"
}

variable "values_file" {
  type    = string
  default = ""
}

variable "dashboards" {
  type    = map(string)
  default = {}
  description = "Map of dashboard-name => path-to-json-file"
}
