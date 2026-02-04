variable "HCP_CLIENT_ID" {
  type      = string
  sensitive = true
}

variable "HCP_CLIENT_SECRET" {
  type      = string
  sensitive = true
}

variable "HCP_CLOUD_PROVIDER" {
  type = string
}

variable "HCP_HVN_CIDR" {
  type = string
}

variable "HCP_HVN_REGION" {
  type    = string
  default = "us-west-2"
}

variable "HCP_HVN_ID" {
  type = string
}

variable "TFE_ORG_NAME" {
  type = string
}

variable "TFE_TOKEN" {
  type      = string
  sensitive = true
}

variable "AWS_REGION" {
  type    = string
  default = "us-west-2"
}

variable "tags" {
  type = map(string)

  default = {
    "Terraform"   = "true"
    "Environment" = "demo"
  }
}
variable "INTERNAL_DOMAIN" {
  type = string
}