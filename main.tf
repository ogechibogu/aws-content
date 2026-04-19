terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket  = "terraform-shared-statefiles"
    key     = "spacelift-experiment/aws-content/terraform.tfstate"
    region  = "eu-west-2"
    encrypt = true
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
variable "cust_tag" {default = "defaultvalue"} 

resource "random_id" "this" {
  byte_length = 8
}

resource "aws_s3_bucket" "this" {
  bucket = local.name

  tags = {
    Name = local.name
    Site = var.site
    Pod  = var.pod_num
    custom_tag = var.cust_tag
    tag1 = "value1"
    tag2 = "value2"
  }
}