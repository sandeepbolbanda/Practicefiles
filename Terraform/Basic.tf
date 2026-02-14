resource "aws" {
    region = "ap-south-1"
    access_key = "jhafhhjbvkjbk"
    secret_key = "jhsvcjhggcb214365723875245tuy3f4878734y"
}

providers "aws_instance" "firstec2instance" {
    ami = "jhabscjhbhgfgeb27yt748"
    instance_type = "t2-micro"
    key_name = "sjafhjkfd.pem"
    security_group = "launch-wizard-1"
tags = {
    Name = "Terraform server "
    }
}

