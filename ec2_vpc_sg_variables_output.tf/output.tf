output "ec2" {
  value = "this is ec2 id ${aws_instance.my_ec2.id}"
}
output "vpc" {
  value = "this is vpc id ${aws_vpc.my_vpc.id}"
}
output "public_ip" {
  value = "this is public ip http://${aws_instance.my_ec2.public_ip}"
}

output "private_ip" {
  value = "this is private ip  http://${aws_instance.my_ec2.private_ip}"
}

output "server_name" {
  value = "my server name is ${aws_instance.my_ec2.tags["Name"]} "
}