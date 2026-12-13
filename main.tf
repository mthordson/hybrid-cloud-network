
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

resource "aws_ec2_transit_gateway_vpc_attachment" "prod" {
  transit_gateway_id = aws_ec2_transit_gateway.this.id
  vpc_id             = module.prod_vpc.vpc_id
  subnet_ids         = module.prod_vpc.tgw_subnet_ids

  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = {
    Name = "prod-tgw-attachment"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "dev" {
  transit_gateway_id = aws_ec2_transit_gateway.this.id
  vpc_id             = module.dev_vpc.vpc_id
  subnet_ids         = module.dev_vpc.tgw_subnet_ids

  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = {
    Name = "dev-tgw-attachment"
  }
}


resource "aws_ec2_transit_gateway_vpc_attachment" "shared" {
  transit_gateway_id = aws_ec2_transit_gateway.this.id
  vpc_id             = module.shared_vpc.vpc_id
  subnet_ids         = module.shared_vpc.tgw_subnet_ids

  transit_gateway_default_route_table_association = false
  transit_gateway_default_route_table_propagation = false

  tags = {
    Name = "shared-tgw-attachment"
  }
}