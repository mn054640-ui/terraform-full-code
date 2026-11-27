provider "aws" {
  region = "us-west-2"
}

# import {
#   id = aws_instance.server.id
#   to = aws_instance.server
# }

resource "aws_instance" "server" {
  ami           = "ami-0087d113babc82cbe"
  instance_type = "t3.micro"
  user_data     = <<-EOF
              #!/bin/bash
              apt update -y
              apt install nginx -y
              apt install git -y
              systemctl start nginx
              git clone https://github.com/Ritesh-Prasad/Ritesh-Portfolio.git
              mv Ritesh-Portfolio/*  /var/www/html/
              EOF
  tags = {
    Name = "terraform-Import-2"
  }
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-terraform-bucket-server-12345"
}

resource "aws_s3_object" "my_object" {
  bucket = aws_s3_bucket.my_bucket.id
  key    = "file.txt"
  source = "main.tf"
}

output "instance_id" {
  value = aws_instance.server.id
}

output "bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket
}

output "instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = ("http://$(aws_instance.server.public_ip)")
}
