variable "vpc_name" {
  description = "Name of the spoke VPC (prod, dev, or shared)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the spoke VPC"
  type        = string
}

variable "workload_subnet_a_cidr" {
  description = "CIDR block for the workload subnet in AZ-A"
  type        = string
}

variable "workload_subnet_b_cidr" {
  description = "CIDR block for the workload subnet in AZ-B"
  type        = string
}

variable "tgw_subnet_a_cidr" {
  description = "CIDR block for the Transit Gateway subnet in AZ-A"
  type        = string
}

variable "tgw_subnet_b_cidr" {
  description = "CIDR block for the Transit Gateway subnet in AZ-B"
  type        = string
}

variable "az_a" {
  description = "First Availability Zone"
  type        = string
  default     = "us-east-1a"
}

variable "az_b" {
  description = "Second Availability Zone"
  type        = string
  default     = "us-east-1b"
}