resource "aws_iam_role" "test_ssm" {
  name = "hcn-test-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "test_ssm_core" {
  role       = aws_iam_role.test_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "test_ssm" {
  name = "hcn-test-ssm-profile"
  role = aws_iam_role.test_ssm.name
}

data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-arm64"
}

resource "aws_security_group" "prod_test" {
  name        = "prod-test-sg"
  description = "Security group for Production test instance"
  vpc_id      = module.prod_vpc.vpc_id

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
    Name = "prod-test-sg"
  }
}

resource "aws_security_group" "dev_test" {
  name        = "dev-test-sg"
  description = "Security group for Development test instance"
  vpc_id      = module.dev_vpc.vpc_id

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
    Name = "dev-test-sg"
  }
}

resource "aws_security_group" "shared_test" {
  name        = "shared-test-sg"
  description = "Security group for Shared Services test instance"
  vpc_id      = module.shared_vpc.vpc_id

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
    Name = "shared-test-sg"
  }
}

resource "aws_instance" "prod_test" {
  ami                    = data.aws_ssm_parameter.al2023.value
  instance_type          = "t4g.micro"
  subnet_id              = module.prod_vpc.workload_subnet_a_id
  vpc_security_group_ids = [aws_security_group.prod_test.id]
  iam_instance_profile   = aws_iam_instance_profile.test_ssm.name

  tags = {
    Name = "prod-test"
  }
}

resource "aws_instance" "dev_test" {
  ami                    = data.aws_ssm_parameter.al2023.value
  instance_type          = "t4g.micro"
  subnet_id              = module.dev_vpc.workload_subnet_a_id
  vpc_security_group_ids = [aws_security_group.dev_test.id]
  iam_instance_profile   = aws_iam_instance_profile.test_ssm.name

  tags = {
    Name = "dev-test"
  }
}

resource "aws_instance" "shared_test" {
  ami                    = data.aws_ssm_parameter.al2023.value
  instance_type          = "t4g.micro"
  subnet_id              = module.shared_vpc.workload_subnet_a_id
  vpc_security_group_ids = [aws_security_group.shared_test.id]
  iam_instance_profile   = aws_iam_instance_profile.test_ssm.name

  tags = {
    Name = "shared-test"
  }
}