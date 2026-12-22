terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "first" {
  input = "My first Terraform resource"
}

output "message" {
  value = terraform_data.first.output
}