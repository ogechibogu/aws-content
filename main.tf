terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-shared-statefiles"
    key            = "spacelift-experiment/aws-content/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
  }
}

provider "aws" {
  region = "us-east-1"
}

locals {
  name = "aws-content-pod-${var.pod_num}-${random_id.this.hex}"
}

variable "env" {}
variable "site" {}
variable "pod_num" {}

resource "random_id" "this" {
  byte_length = 8
}

resource "aws_s3_bucket" "this" {
  bucket = local.name

  tags = {
    Name        = local.name
    Site        = var.site
    Pod         = var.pod_num
    tag1        = "value1"
    tag2        = "value2"
  }
}