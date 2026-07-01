variable "aws_region" {
  description = "AWS Region"
  default = "ap-southeast-1"
}

variable "instance_key_name" {
  description = "EC2 instance key pair"
  type = string
  default = "terraform-test-key-pair"
}