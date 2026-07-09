variable "ami_id" { type = string }
variable "instance_type" { type = string }
variable "key_pair_name" { type = string }
variable "instance_name" { type = string }

resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_pair_name

  tags = {
    Name = var.instance_name
  }
}

output "instance_id" { value = aws_instance.this.id }
output "public_ip" { value = aws_instance.this.public_ip }
output "primary_network_interface_id" { value = aws_instance.this.primary_network_interface_id }
