 terraform {
      backend "s3" {
        bucket       = "my-terraform-state1012"
        key          = "test_backend_1012260830/dev/terraform.tfstate"
        region       = "us-east-1"
        use_lockfile = true
        encrypt      = true
      }
    }
  
    provider "aws" {
      region = "us-east-1"
    }
  
    # Simple test resource to verify remote backend
    resource "time_static" "bucket_created" {}
  
    resource "aws_s3_bucket" "test_backend" {
      bucket = "test-remote-backend-${random_string.bucket_suffix.result}"
  
      tags = {
        Name        = "Test Backend Bucket"
        Environment = "dev"
        CreatedAt   = time_static.bucket_created.rfc3339
      } 
    }
  
    resource "random_string" "bucket_suffix" {
      length  = 8 
      special = false
      upper   = false
    }