resource "aws_route53_zone" "internal" {
  name = "summit.internal"

  vpc {
    vpc_id = module.prod_vpc.vpc_id
  }

  vpc {
    vpc_id = module.dev_vpc.vpc_id
  }

  vpc {
    vpc_id = module.shared_vpc.vpc_id
  }

  tags = {
    Name = "summit-internal"
  }
}

resource "aws_route53_record" "prod_test" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "prod-test.summit.internal"
  type    = "A"
  ttl     = 300
  records = [aws_instance.prod_test.private_ip]
}

resource "aws_route53_record" "dev_test" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "dev-test.summit.internal"
  type    = "A"
  ttl     = 300
  records = [aws_instance.dev_test.private_ip]
}

resource "aws_route53_record" "shared_test" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "shared-test.summit.internal"
  type    = "A"
  ttl     = 300
  records = [aws_instance.shared_test.private_ip]
}
