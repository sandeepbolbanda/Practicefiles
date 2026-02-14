###### Here is an example to 
provider "aws" {
    profile = "default"
    region = "us-west-2"
}
resource "aws_key_pair" "example" {
    key_name = "examplekey"
    public_key = file("~/.ssh/terraform.pub")
}
resource "aws_instance" "example" {
    key_name = aws_key_pair.example.key_name
    ami = "ami-04590e7389a6e577c"
    instance_type = "t2.micro"

connection {
    type = "ssh"
    user = "ec2-user"
    private_key = file("~/.ssh/terraform")
    host = self.public_ip
}

// Example - In case of remote or local Provisioner failure "on_failure" below will applicable 
resource "aws_instance" "web" {
    provisioner "local-exec" {
    command =  "{echo The server's IP address is ${self.private_ip}"
    on_failure = "continue" ##### This P
    }
}

provisioner "remote-exec" {
    inline = ["sudo amazon-linux-extras enable nginx1.12","sudo yum -y install nginx","sudo systemctl start nginx",]
}
}


