provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "hybrid-cloud-network"
      Environment = "lab"
      ManagedBy   = "Terraform"
    }
  }
}