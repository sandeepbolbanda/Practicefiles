# 1. The Default Provider (e.g., N. Virginia)
provider "aws" {
 𝗿𝗲𝗴𝗶𝗼𝗻 = "𝘂𝘀-𝗲𝗮𝘀𝘁-𝟭"
}
# 2. The Secondary Provider (e.g., Mumbai)
provider "aws" {
 alias = "mumbai_dr" # <--- This is the crucial part
 𝗿𝗲𝗴𝗶𝗼𝗻 = "𝗮𝗽-𝘀𝗼𝘂𝘁𝗵-𝟭"
}
# This goes to us-east-1 (Default)
resource "aws_instance" "web_server_primary" {
 ami      = "ami-12345678"
 instance_type = "t2.micro"
}
# This goes to ap-south-1 (Mumbai)
resource "aws_instance" "web_server_dr" {
 𝗽𝗿𝗼𝘃𝗶𝗱𝗲𝗿   = 𝗮𝘄𝘀.𝗺𝘂𝗺𝗯𝗮𝗶_𝗱𝗿 # <--- 𝗥𝗲𝗳𝗲𝗿𝗲𝗻𝗰𝗲 𝘁𝗵𝗲 𝗮𝗹𝗶𝗮𝘀 𝗵𝗲𝗿𝗲
 ami      = "ami-87654321" 
 instance_type = "t2.micro"
}
module "vpc_mumbai" {
 source = "./modules/vpc"
  
 # must explicitly tell the module which provider to use
 𝗽𝗿𝗼𝘃𝗶𝗱𝗲𝗿𝘀 = {
  𝗮𝘄𝘀 = 𝗮𝘄𝘀.𝗺𝘂𝗺𝗯𝗮𝗶_𝗱𝗿
 }
}
