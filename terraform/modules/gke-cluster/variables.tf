variable "cluster_name" {
  type = string
}

variable "location" {
  type    = string
  default = "us-central1"
}

variable "node_count" {
  type    = number
  default = 2
}

variable "machine_type" {
  type    = string
  default = "e2-medium"
}
