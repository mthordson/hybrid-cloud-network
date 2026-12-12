terraform {
  backend "s3" {
    bucket       = "491203819571-terraform-state"
    key          = "hybrid-cloud-network/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
