resource "aws_instance" "web" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = var.key_name

  tags = {
    Name = "Terraform-EC2-EIP"
  }
}

resource "aws_eip" "web_eip" {
  instance = aws_instance.web.id

  tags = {
    Name = "Terraform-EIP"
  }
}