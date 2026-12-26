terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.50"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

terraform {
  backend "s3" {
    bucket       = "my-terraform-state2607"
    key          = "state/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}
# Latest Ubuntu AMI
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"]
}

# EC2
 resource "aws_instance" "server" {
  count         = 2
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  key_name      = "jenkins_key"

  user_data = <<-EOF
#!/bin/bash
apt-get update
apt-get install -y fontconfig openjdk-21-jre
java -version
EOF

  tags = {
    Name = "Jenkins-${count.index + 1}"
  }
}


output "aws_instance_public_ip" {
  value = aws_instance.server[*].public_ip
}

