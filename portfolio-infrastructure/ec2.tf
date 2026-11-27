

resource "aws_instance" "server" {
  ami                         = var.ami-id
  instance_type               = var.instance-type
  subnet_id                   = aws_subnet.public-subnets.id
  associate_public_ip_address = true
  security_groups             = [aws_security_group.sg.id]

  user_data = <<-EOF
    #!/bin/bash
    apt update -y
    apt install nginx -y
    apt install git -y
    systemctl enable nginx
    systemctl start nginx
    cd /tmp
    git clone ${var.github-repo-url}
    cp -r Ritesh-Portfolio/. /var/www/html/
  EOF

  tags = {
    Name = var.server-name
  }
}


