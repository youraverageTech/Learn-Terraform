provider "aws" {
  region = var.aws_region
  profile = "dev1"
}

resource "aws_vpc" "terraform-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "vpc-test"
  }
}

resource "aws_internet_gateway" "terraform-igw" {
  vpc_id = aws_vpc.terraform-vpc.id
  tags = {
    Name = "terraform-internet-gateway"
  }
}

resource "aws_route_table" "terraform-rt" {
  vpc_id = aws_vpc.terraform-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.terraform-igw.id
  }

  route {
    ipv6_cidr_block        = "::/0"
    gateway_id = aws_internet_gateway.terraform-igw.id
  }

  tags = {
    Name = "terraform-route-table"
  }
}

resource "aws_subnet" "subnet-1" {
  vpc_id = aws_vpc.terraform-vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "ap-southeast-1a"
  tags = {
    Name = "terraform-subnet-1"
  }
}

resource "aws_route_table_association" "terraform-rta" {
  subnet_id = aws_subnet.subnet-1.id
  route_table_id = aws_route_table.terraform-rt.id
}

resource "aws_security_group" "vpc-sg" {
  name = "vpc-sg"
  vpc_id = aws_vpc.terraform-vpc.id
  ingress {
    description = "Allow ssh"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "Allow HTTPS"
    from_port = 443
    to_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "Allow HTTP"
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all ip and port outbond"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_web_ssh"
  }
}

resource "aws_network_interface" "terraform-ni" {
  subnet_id       = aws_subnet.subnet-1.id
  private_ips     = ["10.0.1.50"]
  security_groups = [aws_security_group.vpc-sg.id]
}

resource "aws_eip" "one" {
  domain                    = "vpc"
  network_interface         = aws_network_interface.terraform-ni.id
  associate_with_private_ip = "10.0.1.50"
  depends_on = [aws_internet_gateway.terraform-igw]
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}

resource "aws_instance" "terraform-ec2-instance" {
  ami = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  availability_zone = "ap-southeast-1a"
  key_name = var.instance_key_name
  network_interface {
    network_interface_id = aws_network_interface.terraform-ni.id
    device_index = 0
  }
  user_data = <<-EOF
              #!/bin/bash
              sudo apt update -y
              sudo apt install apache2 -y
              sudo systemctl start apache2
              sudo bash -c 'echo first web server Hello World > /var/www/html/index.html'
              EOF
  tags = {
    Name = "terraform-ec2-test"
  }
}

output "instance_publicip" {
    description = "EC2 Instance Public IP"
    value = aws_instance.terraform-ec2-instance.public_ip
}

output "instance_publicdns" {
    description = "EC2 Instance Public DNS"
    value = aws_instance.terraform-ec2-instance.public_dns
}

output "instance_key_pair" {
    description = "EC2 key_name"
    value = aws_instance.terraform-ec2-instance.key_name
}