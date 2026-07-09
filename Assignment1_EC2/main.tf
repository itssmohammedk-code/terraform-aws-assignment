provider "aws" {
  region = "us-east-1"
}

module "ec2_instance" {
  source        = "./modules/ec2"
  ami_id        = "ami-0b6d9d3d33ba97d99"
  instance_type = "t3.micro"
  key_pair_name = "my-ec2-key"
  instance_name = "Assignment1-Instance"
}

output "instance_id" { value = module.ec2_instance.instance_id }
output "public_ip" { value = module.ec2_instance.public_ip }
output "primary_network_interface_id" { value = module.ec2_instance.primary_network_interface_id }
