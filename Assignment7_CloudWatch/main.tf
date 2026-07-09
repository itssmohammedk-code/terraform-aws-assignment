provider "aws" {
  region = "us-east-1"
}

# Fetch the outputs from Assignment 1's state
data "terraform_remote_state" "ec2" {
  backend = "local"
  config = {
    path = "../Assignment1_EC2/terraform.tfstate"
  }
}

module "cloudwatch_alarm" {
  source        = "./modules/cloudwatch"
  instance_id   = data.terraform_remote_state.ec2.outputs.instance_id
  cpu_threshold = 80
}

output "alarm_name" { value = module.cloudwatch_alarm.alarm_name }
