output "api_endpoint" {
  description = "URL do API Gateway"
  value       = module.api.api_endpoint
}

output "function_name" {
  description = "Nome da função Lambda"
  value       = module.api.function_name
}

output "function_arn" {
  description = "ARN da função Lambda"
  value       = module.api.function_arn
}
