variable "region-name" {
  description = "The AWS region to deploy resources in"
  default     = "us-west-2"
}

variable "instance-type" {
  description = "The type of EC2 instance to create"
  default     = "t3.micro"
}

variable "ami-id" {
  description = "The AMI ID to use for the EC2 instance"
  default     = "ami-0087d113babc82cbe"
}

variable "github-repo-url" {
  description = "The URL of the GitHub repository to clone"
  default     = "https://github.com/Ritesh-Prasad/Ritesh-Portfolio.git"
}

variable "server-name" {
  description = "The name of the EC2 instance"
  default     = "portfolio-server"
}