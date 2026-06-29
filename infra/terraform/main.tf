module "api" {
  source = "./modules/lambda"

  env         = var.env
  name        = "autovalor-api"
  zip_path    = var.zip_path
  timeout     = var.timeout
  memory_size = var.memory_size

  env_vars = {
    ENV = var.env
  }

  log_retention_days = var.log_retention_days
}
