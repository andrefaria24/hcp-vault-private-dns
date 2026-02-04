terraform {
  required_version = "~> 1.14.0"

  cloud {
    organization = "acfaria-hashicorp"

    workspaces {
      name = "vault-dedicated-private-dns"
    }
  }

  required_providers {
    hcp = {
      source  = "hashicorp/hcp"
      version = " ~> 0.111.0"
    }

    aws = {
      source  = "hashicorp/aws"
      version = " ~> 6"
    }
  }
}