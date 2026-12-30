terraform {
  required_version = ">= 1.5.0"
}

output "status" {
  description = "Sample output used to verify the reusable Terraform workflow."
  value       = "ok"
}
