output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "integration_id" {
  description = "Integration ID"
  value       = try(aws_api_gateway_integration.this[0].id, null)
}
