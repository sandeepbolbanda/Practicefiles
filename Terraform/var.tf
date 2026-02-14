resource "aws_instance" "EC2Instance" {
    count = "${var.NumberofInstance}"
    ami = "${var.ami}"
    instance_type = "${var.InstanceType}"
    key_name = "kjdbfjk.pem"
    security_group = "launch-wizard-1"
    user_data = "${file("packages.sh")}"
tags = {
    Name = "instance created from variable ${count.index}" # for count index parameter used to name different
}
}

variable "ami" {
    default = "djsvjhjvdbjdvbbdvewieytiuyuigh"
    description = "Fetching AMI by terraform"
}

variable "InstanceType" {
    default = "t2-micro"
    description = "T2-micro instance by Terrafomr"
}

variable "NumberofInstance" {
    description = "Creation of numbers"
    default = "4"
}


commands

terraform apply -auto-approve -var NumberofInstance=2 (to override var parameter)

1.#
2.//
3.
/*

*/
