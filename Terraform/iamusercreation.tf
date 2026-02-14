## Single IAM user creation

resource "aws_iam_user" "IAMUSER" {
    name = "Nika"
    
}

### Multiple user creation ##
resource "aws_iam_user" "IAMUSER's" {
    count = length(var.usernames)
    name = var.usernames[count.index]
  
}

variable "usernames" {
    type = list(string)
    defadefault = [ "a","b","c" ]
  
}

 