variable "instance_id" { type = string }

# Step 1: Allocate an Elastic IP
resource "aws_eip" "this" {
  domain = "vpc"
}

# Step 2: Attach the Elastic IP to the EC2 instance
resource "aws_eip_association" "this" {
  instance_id   = var.instance_id
  allocation_id = aws_eip.this.id
}

output "public_ip" { value = aws_eip.this.public_ip }
