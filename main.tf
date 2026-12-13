
module "prod_vpc" {
  source = "./modules/vpc"

  vpc_name = "prod"
  vpc_cidr = "10.20.0.0/16"

  workload_subnet_a_cidr = "10.20.10.0/24"
  workload_subnet_b_cidr = "10.20.20.0/24"

  tgw_subnet_a_cidr = "10.20.110.0/28"
  tgw_subnet_b_cidr = "10.20.120.0/28"
}

module "dev_vpc" {
  source = "./modules/vpc"

  vpc_name = "dev"
  vpc_cidr = "10.30.0.0/16"

  workload_subnet_a_cidr = "10.30.10.0/24"
  workload_subnet_b_cidr = "10.30.20.0/24"

  tgw_subnet_a_cidr = "10.30.110.0/28"
  tgw_subnet_b_cidr = "10.30.120.0/28"
}

module "shared_vpc" {
  source = "./modules/vpc"

  vpc_name = "shared"
  vpc_cidr = "10.10.0.0/16"

  workload_subnet_a_cidr = "10.10.10.0/24"
  workload_subnet_b_cidr = "10.10.20.0/24"

  tgw_subnet_a_cidr = "10.10.110.0/28"
  tgw_subnet_b_cidr = "10.10.120.0/28"
}

resource "aws_ec2_transit_gateway" "this" {
  default_route_table_association = "disable"
  amazon_side_asn                 = 64512
  default_route_table_propagation = "disable"

  tags = {
    Name = "hcn-tgw"
  }
}