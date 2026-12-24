resource "local_file" "my_file" {
  filename = "hello.txt"
  content  = "Hello! I created this file using Terraform."
}