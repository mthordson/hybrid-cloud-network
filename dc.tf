resource "aws_vpc" "dc" {
  cidr_block           = "172.16.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "dc-vpc"
  }
}

resource "aws_subnet" "dc_public" {
  vpc_id            = aws_vpc.dc.id
  cidr_block        = "172.16.10.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "dc-public-router"
  }
}

resource "aws_subnet" "dc_private" {
  vpc_id            = aws_vpc.dc.id
  cidr_block        = "172.16.20.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "dc-private-server"
  }
}

resource "aws_internet_gateway" "dc" {
  vpc_id = aws_vpc.dc.id

  tags = {
    Name = "dc-igw"
  }
}

resource "aws_route_table" "dc_public" {
  vpc_id = aws_vpc.dc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dc.id
  }

  tags = {
    Name = "dc-public-rt"
  }
}

resource "aws_route_table_association" "dc_public" {
  subnet_id      = aws_subnet.dc_public.id
  route_table_id = aws_route_table.dc_public.id
}

data "aws_ssm_parameter" "ubuntu" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/arm64/hvm/ebs-gp3/ami-id"
}

resource "aws_security_group" "dc_router" {
  name        = "dc-router-sg"
  description = "Security group for the data center VPN router"
  vpc_id      = aws_vpc.dc.id

  # IKE - IPsec tunnel negotiation
  ingress {
    from_port   = 500
    to_port     = 500
    protocol    = "udp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # NAT Traversal - IPsec encapsulation
  ingress {
    from_port   = 4500
    to_port     = 4500
    protocol    = "udp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # ICMP - Connectivity testing
  ingress {
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = ["10.0.0.0/8", "172.16.0.0/16"]
  }

  # Internal Data Center Traffic
  ingress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["172.16.0.0/16"]
  }

  # Allow All Outbound Traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "dc-router-sg"
  }
}

resource "aws_instance" "dc_router" {
  ami                    = data.aws_ssm_parameter.ubuntu.value
  instance_type          = "t4g.micro"
  subnet_id              = aws_subnet.dc_public.id
  vpc_security_group_ids = [aws_security_group.dc_router.id]
  iam_instance_profile   = aws_iam_instance_profile.test_ssm.name
  source_dest_check      = false

  user_data = replace(templatefile("${path.module}/router/user_data.sh.tftpl", {
    router_eip  = aws_eip.dc_router.public_ip
    tunnel1_ip  = aws_vpn_connection.dc.tunnel1_address
    tunnel2_ip  = aws_vpn_connection.dc.tunnel2_address
    tunnel1_psk = aws_vpn_connection.dc.tunnel1_preshared_key
    tunnel2_psk = aws_vpn_connection.dc.tunnel2_preshared_key
  }), "\r", "")

  user_data_replace_on_change = true

  tags = {
    Name = "dc-router"
  }
}

resource "aws_eip" "dc_router" {
  domain = "vpc"

  depends_on = [aws_internet_gateway.dc]

  tags = {
    Name = "dc-router-eip"
  }
}

resource "aws_eip_association" "dc_router" {
  instance_id   = aws_instance.dc_router.id
  allocation_id = aws_eip.dc_router.id
}

resource "aws_route_table" "dc_private" {
  vpc_id = aws_vpc.dc.id

  route {
    cidr_block           = "10.0.0.0/8"
    network_interface_id = aws_instance.dc_router.primary_network_interface_id
  }

  tags = {
    Name = "dc-private-rt"
  }
}

resource "aws_route_table_association" "dc_private" {
  subnet_id      = aws_subnet.dc_private.id
  route_table_id = aws_route_table.dc_private.id
}

resource "aws_security_group" "dc_server" {
  name        = "dc-server-sg"
  description = "Security group for the data center server"
  vpc_id      = aws_vpc.dc.id

  ingress {
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = ["10.0.0.0/8", "172.16.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "dc-server-sg"
  }
}

resource "aws_instance" "dc_server" {
  ami                    = data.aws_ssm_parameter.al2023.value
  instance_type          = "t4g.micro"
  subnet_id              = aws_subnet.dc_private.id
  vpc_security_group_ids = [aws_security_group.dc_server.id]

  tags = {
    Name = "dc-server"
  }
}
