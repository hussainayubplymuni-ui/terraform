variable "ami_id" {
  type    = string
  default = "ami-ubuntu2404-arm64"
}

variable "instance_type" {
  type    = string
  default = "t4g.micro"
}

variable "storage_size" {
  type    = number
  default = 8
}

variable "key_name" {
  type    = string
  default = "hussain-terraform-key"
}

variable "sg_name" {
  type    = string
  default = "hussain-terraform-sg"
}

variable "vpc_id" {
  type    = string
  default = "vpc-default-us-east-1"
}

variable "ssh_cidr" {
  type    = string
  default = "223.123.36.166/32"
}