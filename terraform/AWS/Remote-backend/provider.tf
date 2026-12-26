terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.1"
    }

    time = {
      source = "hashicorp/time"
    }
  }
}
