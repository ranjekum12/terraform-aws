resource "aws_instance" "security-mkt-stage61" {
  ami           = var.ami
  instance_type = var.instance_type
  
  tags = {
    Name = var.instance_name[count.index]
  }
  count = length(var.instance_name)

}
