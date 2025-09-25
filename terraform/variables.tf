variable "aws_region" {
  type    = string
  default = "eu-west-2"
}

variable "project" {
  type    = string
  default = "project-bedrock"
}

variable "environment" {
  type    = string
  default = "prod"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnets" {
  type = list(string)
  default = ["10.0.0.0/24","10.0.1.0/24"]
}

variable "private_subnets" {
  type = list(string)
  default = ["10.0.10.0/24","10.0.11.0/24"]
}

# EKS node group mins / maxs
variable "node_groups" {
  type = map(any)
  default = {
    default = {
      desired_capacity = 2
      max_capacity     = 3
      min_capacity     = 2
      instance_type    = "t3.medium"
    }
  }
}
