resource "aws_vpc" "sandeep_main" {
  cidr_block = "10.0.0.0/16"
  tags = {
    name = "vpc"
    Env  = "Dev"
  }
}

resource "aws_subnet" "main" {

  availability_zone = "ap-south-1a"
  vpc_id            = aws_vpc.sandeep_main.id
  cidr_block        = "10.0.0.0/24"
  tags = {
    name = "from-tf"

  }

}

resource "aws_subnet" "base" {

  availability_zone = "ap-south-1b"
  vpc_id            = aws_vpc.sandeep_main.id
  cidr_block        = "10.0.1.0/24"
  tags = {
    name = "from-tf"

  }

}

resource "aws_subnet" "app" {

  availability_zone = "ap-south-1c"
  vpc_id            = aws_vpc.sandeep_main.id
  cidr_block        = "10.0.2.0/24"
  tags = {
    name = "from-tf"

  }

}

resource "aws_subnet" "db" {

  availability_zone = "ap-south-1a"
  vpc_id            = aws_vpc.sandeep_main.id
  cidr_block        = "10.0.3.0/24"
  tags = {
    name = "from-tf"

  }

}
