resource "aws_security_group" "MySGforTerraform" {
    name = "MySG created for web server"
    description = "TF is creating SG"
    vpc_id = "vpc-dghsdg76w"
  
    ingress {
        description = "enabling for INbound rule"
        from_port = "8080"
        to_port = "8080"
        protocol = "tcp"
        cidr_blocks = "["0.0.0.0/0"]"
  }

    egress {
        description = "Creating for Outbound rule"
        from_port = "8080"
        to_port = "9808"
        protocol = "tcp"
        cidr_blocks = "["0.0.0.0/0"]"
    }
    tags = {
        Name = "SG for new web servers"
    }
}