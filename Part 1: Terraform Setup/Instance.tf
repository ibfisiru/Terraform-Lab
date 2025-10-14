terraform {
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

resource "aws_instance" "Test-Server" {
  ami           = "ami-0360c520857e3138f" #AMI must be in the same AZ/Region as defined in Terraform Doc
  instance_type = "t3.micro"
}
