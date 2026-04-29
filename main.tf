# VPC
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name    = "morgan-vpc"
    Project = "tf-aws-starter"
  }
}

# Public Subnet
resource "aws_subnet" "public" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "eu-west-2a"

  tags = {
    Name    = "morgan-public-subnet"
    Project = "tf-aws-starter"
  }
}

# EC2 Instance
resource "aws_instance" "web" {
  ami           = "ami-0b45ae66668865cd6"
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.public.id

  tags = {
    Name    = "morgan-ec2"
    Project = "tf-aws-starter"
  }
}