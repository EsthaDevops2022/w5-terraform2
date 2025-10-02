// This is the code for creating a VPC in AWS using Terraform
resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"  // class B 65536 IPs

    tags = {
        Name = "Terraform_Vpc"
        env = "Dev"
    }
}

// Internet Gateway creation
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my_vpc.id

  tags = {
    Name = "Terraform-IGW"
  }
}

// Public Subnet creation
resource "aws_subnet" "public1" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = "10.0.1.0/24" // class C 256 IPs
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform-public-Sub1"
  }
}

resource "aws_subnet" "public2" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = "10.0.2.0/24" // class C 256 IPs
  availability_zone = "us-east-1b"

  tags = {
    Name = "Terraform-public-Sub2"
  }
}

// Private Subnet creation
resource "aws_subnet" "private1" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = "10.0.3.0/24" // class C 256 IPs
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform-private-Sub1"
  }
}

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.my_vpc.id
  cidr_block = "10.0.4.0/24" // class C 256 IPs
  availability_zone = "us-east-1b"

  tags = {
    Name = "Terraform-private-Sub2"
  }
}

// Security Group creation
resource "aws_security_group" "web_sg" {
  name        = "web-security-group"
  description = "Allow SSH, HTTP, and custom port 8080"
  vpc_id      = aws_vpc.my_vpc.id  # Replace with your actual VPC ID

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Custom App Port"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "web-sg"
  }
}
