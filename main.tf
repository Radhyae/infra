terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Simple, low-risk resource to test with
resource "aws_ssm_parameter" "atlantis_test" {
  name  = "/poc/atlantis-status"
  type  = "String"
  value = "Working perfectly via Minikube!"
}
