resource "aws_instance" "EC2Instance" {
    count = "3"
    ami = "hbchjbhjgfdhbbiowyq3ujfqe"
    instance_type = "t2-micro"
    key_name = "jshdfjsh.pem"
    security_group = "launch-wizard-1"
    tags = {
        Name = "Terraform created ec2instance"
    }
}
