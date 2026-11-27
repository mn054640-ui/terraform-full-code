output "instance_id" {
  value = aws_instance.server.id
}

output "instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = "http://${aws_instance.server.public_ip}"
}
