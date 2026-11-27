
resource "aws_instance" "my_ec2" {
  ami           = var.ami-name
  instance_type = var.instance-type

  # key_name = "my-key-pair"

  subnet_id                   = aws_subnet.public_subnet.id
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.my_sg.id
  ]

  user_data = <<-EOF
    #!/bin/bash
    apt update -y
    apt install apache2 -y
    systemctl enable apache2
    systemctl start apache2
  EOF

  tags = {
    Name = var.server-name
  }
}
