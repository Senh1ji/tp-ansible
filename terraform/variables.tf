variable "aws_region" {
  description = "Région AWS"
  type        = string
}

variable "vpc_id" {
  description = "ID du VPC existant"
  type        = string
}

variable "subnet_public_cidrs" {
  description = "CIDRs des 2 subnets publics"
  type        = list(string)
  default     = ["50.20.18.0/24", "50.20.6.0/24"]
}

variable "availability_zone" {
  description = "Availability Zone"
  type        = string
}

variable "ami_id" {
  description = "Ubuntu 24.04 LTS AMI ID pour ap-south-1"
  type        = string
  default     = "ami-019715e0d74f695be"
}

variable "instance_type" {
  description = "Type d'instance EC2"
  type        = string
  default     = "t3.medium"
}