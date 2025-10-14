terraform {
  backend "s3" {
    bucket         = "fphn-terraform-state" # BUCKET NAME
    key            = "backend/import-bootstrap/terraform.tfstate"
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

variable "db_pass_1" {
  description = "password for database "
  type        = string
  sensitive   = true
}


locals {
  environment_name = "staging"
}

module "webappStaging" {
  source = "/Path/toWebAppModule"

  # Input Variables
  bucket_name      = "webappbucket-${local.environment_name}"
  app_name         = "web-app-1"
  environment_name = local.environment_name
  instance_type    = "t3.micro"
  create_dns_zone  = false
  db_name          = "webapp${local.environment_name}"
  db_user          = "webAppuser"
  db_pass          = var.db_pass_1
}
