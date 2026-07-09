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

module "eip" {
  source      = "./modules/eip"
  instance_id = data.terraform_remote_state.ec2.outputs.instance_id
}

output "elastic_ip" { value = module.eip.public_ip }
