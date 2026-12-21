terraform {
    required_providers {
      aws ={
        source = "hashicorp/aws"
        version ="~> 5.92"
      }
    }
}


provider "aws" {
  region = "eu-north-1"
}
resource "aws_instance" "myserver" {
    ami =var.ami_value
    instance_type = var.instance_type_value
    subnet_id = var.subnet_id_value
}
