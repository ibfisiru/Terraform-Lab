# Create a GLOBAL directory and define the include the items that will be used across BOTH environments. In this case, DNS
# Before running deploying in either environment, make sure to go into this directory (global) and run 'terraform init' and 'terraform apply'

terraform {
  backend "s3" {
    bucket         = "fphn-terraform-state" # BUCKET NAME
    key            = "webApp/import-bootstrap/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-locking"
    encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}


# Route53 zone is shared across staging and production
resource "aws_route53_zone" "primary" {
  name = "devopsdeployed.com"
}
