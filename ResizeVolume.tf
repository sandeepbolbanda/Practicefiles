resource "aws_instance" "demo_instance" {
    ami = data.aws_ami.ubuntu.id
    instance_type = "t3.micro"
    key_name = "key_name"
    vpc_security_group_ids = [
aws_security_group.security_ssh.id
    ]
root_block_device {
    delete _on_termination = true
    encrypted =     false
    volume_size =   10
    volume_type =   "gp3"
}
    tags = {
        Name = "demo"
    }
}
# Trigger to resize Root Volume - when change in volume_size

resource "terraform_data" "resize_volume" {
    triggers_replace = {
        volume_size = aws_instance.demo_instance.root_block_device[0].volume_size
    }
provisioner "remote-exec" {
    inline = [
    "sudo growpart /dev/nvme0n1 1"
    "sudo resizefs /dev/nvme0n1p1"
connection {
type
= "ssh"
user
= "ubuntu"
private
_key = file( "key_name. pem")
host
= aws_instance.demo_instance.public_ip
