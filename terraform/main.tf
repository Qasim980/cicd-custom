terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_instance" "web" {
  ami = var.ami_id
    instance_type = "t3.mcro"

  tags = {
    Name = "cicd-terraform-lint"
  }
}