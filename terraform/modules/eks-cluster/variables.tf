variable "cluster_name" {
  type = string
}

variable "cluster_version" {
  type    = string
  default = "1.27"
}

variable "vpc_id" {
  type = string
}

variable "subnets" {
  type = list(string)
}

variable "node_groups" {
  type = map(any)
  default = {
    default = {
      desired_capacity = 2
      instance_type    = "t3.medium"
    }
  }
}

variable "tags" {
  type = map(string)
  default = {}
}
