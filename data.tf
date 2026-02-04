# aws-demo-network workspace remote state
data "terraform_remote_state" "aws-demo-network" {
  backend = "remote"

  config = {
    organization = "acfaria-hashicorp"
    workspaces = {
      name = "aws-demo-network"
    }
  }
}

# lab-domain-controller workspace remote state
data "terraform_remote_state" "lab-domain-controller" {
  backend = "remote"

  config = {
    organization = "acfaria-hashicorp"
    workspaces = {
      name = "lab-domain-controller"
    }
  }
}

# HCP network
data "hcp_hvn" "default_network" {
  hvn_id = var.HCP_HVN_ID
}

# AWS VPC network ARN
data "aws_arn" "peer" {
  arn = data.terraform_remote_state.aws-demo-network.outputs.vpc_arn
}

# Get AWS Caller Identity
data "aws_caller_identity" "current" {}