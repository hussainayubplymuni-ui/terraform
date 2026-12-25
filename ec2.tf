
# 1. Create a key pair using your existing public key
resource "aws_key_pair" "hussain_key" {
  provider   = aws.ec2
  key_name   = "hussain-terraform-key"
  public_key = file(pathexpand("~/.ssh/terraform-key.pub"))
}

# 2. Create a security group
resource "aws_security_group" "hussain_sg" {
  provider    = aws.ec2
  name        = "hussain-terraform-sg"
  description = "Security group for Hussain's EC2"
  vpc_id      = "vpc-default-us-east-1"

  # Allow SSH
  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["223.123.36.166/32"]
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

# 3. Create EC2 instance
resource "aws_instance" "hussain_server" {
  provider      = aws.ec2
  ami           = "ami-ubuntu2404-arm64"
  instance_type = "t4g.micro"

  key_name = aws_key_pair.hussain_key.key_name

  vpc_security_group_ids = [
    aws_security_group.hussain_sg.id
  ]

  tags = {
    Name = "Hussain First Terraform"
  }
}
