terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.64.0"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

# AMI

data "aws_ami" "name" {
  most_recent = true
  owners      = ["amazon"]
}

output "aws_ami" {
  value = data.aws_ami.name.id

}

#AZ

data "aws_availability_zones" "names" {
  state = "available"
}

output "aws_zones" {
  value = data.aws_availability_zones.names.names
}


data "aws_caller_identity" "name" {


}

output "caller_info" {
  value = data.aws_caller_identity.name

}
