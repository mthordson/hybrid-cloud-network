
resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "${var.vpc_name}-vpc"
  }
}

resource "aws_subnet" "workload_a" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.workload_subnet_a_cidr
  availability_zone = var.az_a

  tags = {
    Name = "${var.vpc_name}-workload-a"
  }
}

resource "aws_subnet" "workload_b" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.workload_subnet_b_cidr
  availability_zone = var.az_b

  tags = {
    Name = "${var.vpc_name}-workload-b"
  }
}

resource "aws_subnet" "tgw_a" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.tgw_subnet_a_cidr
  availability_zone = var.az_a

  tags = {
    Name = "${var.vpc_name}-tgw-a"
  }
}

resource "aws_subnet" "tgw_b" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.tgw_subnet_b_cidr
  availability_zone = var.az_b

  tags = {
    Name = "${var.vpc_name}-tgw-b"
  }
}

resource "aws_route_table" "workload" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.vpc_name}-workload-rt"
  }
}

resource "aws_route_table" "tgw" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "${var.vpc_name}-tgw-rt"
  }
}

resource "aws_route_table_association" "workload_a" {
  subnet_id      = aws_subnet.workload_a.id
  route_table_id = aws_route_table.workload.id
}

resource "aws_route_table_association" "workload_b" {
  subnet_id      = aws_subnet.workload_b.id
  route_table_id = aws_route_table.workload.id
}

resource "aws_route_table_association" "tgw_a" {
  subnet_id      = aws_subnet.tgw_a.id
  route_table_id = aws_route_table.tgw.id
}

resource "aws_route_table_association" "tgw_b" {
  subnet_id      = aws_subnet.tgw_b.id
  route_table_id = aws_route_table.tgw.id
}