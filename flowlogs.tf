resource "aws_cloudwatch_log_group" "flow_logs" {
  name              = "/hcn/vpc-flow-logs"
  retention_in_days = 1

  tags = {
    Name = "hcn-vpc-flow-logs"
  }
}

resource "aws_iam_role" "flow_logs" {
  name = "hcn-flow-logs-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "vpc-flow-logs.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name = "hcn-flow-logs-role"
  }
}

resource "aws_iam_role_policy" "flow_logs" {
  name = "hcn-flow-logs-write"
  role = aws_iam_role.flow_logs.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogStream",
          "logs:PutLogEvents",
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams"
        ]
        Resource = "${aws_cloudwatch_log_group.flow_logs.arn}:*"
      }
    ]
  })
}

resource "aws_flow_log" "prod" {
  vpc_id                   = module.prod_vpc.vpc_id
  traffic_type             = "ALL"
  log_destination          = aws_cloudwatch_log_group.flow_logs.arn
  iam_role_arn             = aws_iam_role.flow_logs.arn
  max_aggregation_interval = 60

  tags = {
    Name = "prod-flow-log"
  }
}

resource "aws_flow_log" "dev" {
  vpc_id                   = module.dev_vpc.vpc_id
  traffic_type             = "ALL"
  log_destination          = aws_cloudwatch_log_group.flow_logs.arn
  iam_role_arn             = aws_iam_role.flow_logs.arn
  max_aggregation_interval = 60

  tags = {
    Name = "dev-flow-log"
  }
}

resource "aws_flow_log" "shared" {
  vpc_id                   = module.shared_vpc.vpc_id
  traffic_type             = "ALL"
  log_destination          = aws_cloudwatch_log_group.flow_logs.arn
  iam_role_arn             = aws_iam_role.flow_logs.arn
  max_aggregation_interval = 60

  tags = {
    Name = "shared-flow-log"
  }
}

