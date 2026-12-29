variable "region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-west-2"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}