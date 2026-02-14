output "awsec2instance_Publicip" {
    description = "this statemet is disply the output"
    value = "${aws_instance.EC2Instance.public_ip}"
}

output "awsec2instancePrivateIP" {
    description = "This parameter display Private output"
    value = "${aws_insatnce.EC2Instance.private_ip}"
}