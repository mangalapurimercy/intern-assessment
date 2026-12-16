terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_vpc" "assessment" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name      = "assessment-mercy"
    ManagedBy = "Terraform"
  }
}

resource "aws_subnet" "assessment" {
  vpc_id            = aws_vpc.assessment.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-southeast-2a"

  tags = {
    Name      = "assessment-mercy"
    ManagedBy = "Terraform"
  }
}

output "vpc_id" {
  value = aws_vpc.assessment.id
}

output "subnet_id" {
  value = aws_subnet.assessment.id
}
