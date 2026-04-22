terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-2"
}

locals {
  name = "aws-content-pod-${var.pod_num}-${random_id.this.hex}"
}

variable "env" {}
variable "site" {}
variable "pod_num" {}
variable "cust_tag" {
  type = map(any)
  default = {}
} 

resource "random_id" "this" {
  byte_length = 8
}

resource "aws_s3_bucket" "this" {
  bucket = local.name

  tags = merge({
    Name = local.name
    Site = var.site
    Pod  = var.pod_num
  }, var.cust_tag)
}