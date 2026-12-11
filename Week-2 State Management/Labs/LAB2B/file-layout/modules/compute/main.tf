
data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}




resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = var.instance_type

  metadata_options {
    http_tokens = "required" # enforce IMDSv2
  }

  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "Terraform-Lab-Instance-dev"
  }
}
