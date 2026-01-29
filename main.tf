provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "linux_vm" {
  ami             = "ami-0ff5003538b60d5ec"
  instance_type   = "t2.micro"
  key_name        = "Devops"
  security_groups = ["sniffer-sg"]
  user_data       = file("installHTTPd.sh")
  tags = {
    Name = "user_data_test"
  }
}