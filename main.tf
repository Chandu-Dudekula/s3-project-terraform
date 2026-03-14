provider "aws" {
    region = "us-east-1"
}

module "s3_bucket" {
    source = "../s3-module-terraform"
    bucket_name = var.bucket_name
    #environment = var.environment
}

output "bucket_id" {
  value = module.s3_bucket.bucket_id
}