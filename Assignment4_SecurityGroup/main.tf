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

# Fetch the default VPC (where the EC2 instance was created)
data "aws_vpc" "default" {
  default = true
}

module "security_group" {
  source = "./modules/sg"
  vpc_id = data.aws_vpc.default.id
}

# Attach the security group to the EC2 instance from Assignment 1
resource "aws_network_interface_sg_attachment" "sg_attachment" {
  security_group_id    = module.security_group.security_group_id
  network_interface_id = data.terraform_remote_state.ec2.outputs.primary_network_interface_id
}
