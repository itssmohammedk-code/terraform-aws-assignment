provider "aws" {
  region = "us-east-1"
}

data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "${path.module}/src/index.js"
  output_path = "${path.module}/function.zip"
}

module "lambda" {
  source        = "./modules/lambda"
  function_name = "assignment5-lambda"
  runtime       = "nodejs18.x"
  zip_path      = data.archive_file.lambda_zip.output_path
}

output "lambda_function_name" { value = module.lambda.function_name }
output "lambda_arn" { value = module.lambda.function_arn }
