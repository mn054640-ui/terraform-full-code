provider "aws" {
  region = "us-west-2"
}


import {
  to = aws_instance.web
  id = "i-03c20e3a58de3db96"
}

resource "aws_instance" "web" {
  ami           = "ami-0087d113babc82cbe"
  instance_type = "t3.micro"
  tags = {
    Name = "Ritesh-terraform-import"
  }

}