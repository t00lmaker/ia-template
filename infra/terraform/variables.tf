variable "env" {
  description = "Nome do ambiente (dev, prod)"
  type        = string
}

variable "aws_region" {
  description = "Região AWS"
  type        = string
  default     = "us-east-1"
}

variable "zip_path" {
  description = "Caminho para o zip de deploy da Lambda"
  type        = string
}

variable "timeout" {
  description = "Timeout da Lambda em segundos"
  type        = number
  default     = 30
}

variable "memory_size" {
  description = "Memória da Lambda em MB"
  type        = number
  default     = 256
}

variable "log_retention_days" {
  description = "Retenção de logs no CloudWatch em dias"
  type        = number
  default     = 14
}
