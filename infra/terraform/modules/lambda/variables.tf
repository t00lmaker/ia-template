variable "env" {
  description = "Environment name (dev, prod)"
  type        = string
}

variable "name" {
  description = "Lambda function name"
  type        = string
}

variable "zip_path" {
  description = "Path to the deployment zip"
  type        = string
}

variable "timeout" {
  description = "Lambda timeout in seconds"
  type        = number
  default     = 30
}

variable "memory_size" {
  description = "Lambda memory in MB"
  type        = number
  default     = 256
}

variable "env_vars" {
  description = "Environment variables"
  type        = map(string)
  default     = {}
}

variable "log_retention_days" {
  description = "CloudWatch log retention"
  type        = number
  default     = 14
}
