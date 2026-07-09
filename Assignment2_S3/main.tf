provider "aws" {
  region = "us-east-1"
}

module "s3_bucket" {
  source      = "./modules/s3"
  bucket_name = "my-assignment2-private-bucket-unique-123" # Adjust to a globally unique name
}

output "bucket_name" { value = module.s3_bucket.bucket_name }
output "bucket_arn" { value = module.s3_bucket.bucket_arn }
