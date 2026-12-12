
module "prod_vpc" {
  source = "./modules/vpc"

  vpc_name = "prod"
  vpc_cidr = "10.20.0.0/16"

  workload_subnet_a_cidr = "10.20.10.0/24"
  workload_subnet_b_cidr = "10.20.20.0/24"

  tgw_subnet_a_cidr = "10.20.110.0/28"
  tgw_subnet_b_cidr = "10.20.120.0/28"
}