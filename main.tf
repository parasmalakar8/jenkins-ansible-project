provider "aws" {
  region = "ap-south-1"
}

resource "aws_security_group" "my_sg" {
  name        = "my_security_group"
  description = "Security group for my instances"
  vpc_id      = aws_vpc.my_vpc.id
  

ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}
ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}
ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
}
egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
 }
ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}  

resource "aws_instance" "master" {
  ami           = "ami-088eb9d59b000755d"
  instance_type = "t2.micro"
  key_name = "parash-key"
  subnet_id = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  

  tags = {
    Name = "master"
  }
}

resource "aws_instance" "target1" {
  ami           = "ami-088eb9d59b000755d"
  instance_type = "t2.micro"
  key_name = "parash-key"
  subnet_id = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  
  tags = {
    Name = "target1"
  }
}

resource "aws_instance" "target2" {
  ami           = "ami-088eb9d59b000755d"
  instance_type = "t2.micro"
  key_name = "parash-key"
  subnet_id = aws_subnet.private.id
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  
  tags = {
    Name = "target2"
  }
}

resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "paras_vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id = aws_vpc.my_vpc.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "ap-south-1b"
  map_public_ip_on_launch = true

  tags = {
    Name = "paras_public_subnet"
  }
}

resource "aws_subnet" "private" {
  vpc_id = aws_vpc.my_vpc.id
  cidr_block = "10.0.22.0/24"
  availability_zone = "ap-south-1b"
  map_public_ip_on_launch = false
  tags = {
    Name = "paras-private-subnet"
  }
}