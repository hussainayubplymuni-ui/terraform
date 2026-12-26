output "instance_public_ip" {
  value = aws_instance.hussain_server.public_ip
}

output "instance_private_ip" {
  value = aws_instance.hussain_server.private_ip
}

output "instance_public_dns" {
  value = aws_instance.hussain_server.public_dns
}