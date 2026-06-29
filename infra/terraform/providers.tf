terraform {
  required_version = ">= 1.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Backend configurado via: terraform init -backend-config=environments/<env>/backend.hcl
  backend "s3" {}
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project   = "autovalor"
      Env       = var.env
      ManagedBy = "terraform"
    }
  }
}
