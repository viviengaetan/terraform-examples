terraform {
  backend "local" {
    path = ".state/terraform.tfstate"
  }

  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 6.36"
    }
  }
  required_version = ">1.12"
}