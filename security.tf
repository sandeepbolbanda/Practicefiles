provider "aws" {
    region = "ap-south-1"
    access_key = "jsfjgf"
    secret_key = "jkadbfkjbfjkjfkjebg"
}

resource "aws_instance" "ec2instance" {
    ami = "ajsbfk213uhiuegudvjk"
    instance_type = "t2.micro"
    key_name = "jhabsfjkb.pem"
    security_groups = "launch-wizard"
tags = {
    name = "myec2instance"
}
}

###### Secure the state file with remote backend ###

terraform {
  backend "s3" {
    bucket = "statefile"
    key = "global/s3/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
  }
}