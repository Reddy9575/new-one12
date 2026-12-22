
variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
}

variable "public_cidrs" {
  description = "Public subnet CIDR blocks"
  type        = list(string)
}

variable "private_cidrs" {
  description = "Private subnet CIDR blocks"
  type        = list(string)
}

