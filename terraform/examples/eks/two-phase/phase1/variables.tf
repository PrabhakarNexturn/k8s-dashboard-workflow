variable "aws_region" { type = string }
variable "cluster_name" { type = string }
variable "vpc_id" { type = string }
variable "subnets" { type = list(string) }
variable "cluster_version" { type = string default = "1.27" }
variable "node_groups" { type = map(any) default = {} }
