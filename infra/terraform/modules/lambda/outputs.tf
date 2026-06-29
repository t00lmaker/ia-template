output "function_name" {
  value = aws_lambda_function.this.function_name
}

output "api_endpoint" {
  value = aws_apigatewayv2_stage.default.invoke_url
}

output "function_arn" {
  value = aws_lambda_function.this.arn
}
