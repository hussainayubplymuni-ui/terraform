
# 1. Create a key pair using your existing public key
resource "aws_key_pair" "hussain_key" {
  provider = aws.ec2
  key_name = var.key_name

  public_key = file(pathexpand("~/.ssh/terraform-key.pub"))
}

# 2. Create a security group
resource "aws_security_group" "hussain_sg" {
  provider    = aws.ec2
  name        = var.sg_name
  description = "Security group for Hussain's EC2"
  vpc_id      = var.vpc_id

  # Allow SSH
  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }

  # Allow HTTP
  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "hussain_server" {
  provider      = aws.ec2
  ami           = var.ami_id
  instance_type = var.instance_type
  user_data = file("nginx-install.sh")


  key_name = aws_key_pair.hussain_key.key_name

  vpc_security_group_ids = [
    aws_security_group.hussain_sg.id
  ]

  root_block_device {
    volume_size = var.storage_size
    volume_type = "gp3"
  }

  tags = {
    Name = "Hussain First Terraform"
  }
}