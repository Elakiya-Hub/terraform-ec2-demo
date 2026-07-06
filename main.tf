terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

provider "aws" {
  alias  = "west"
  region = "us-west-2"
}

resource "aws_instance" "east_instance" {
  ami           = "ami-06067086cf86c58e6"   
  instance_type = "t3.micro"

  tags = {
    Name = "EC2-East"
  }
}

resource "aws_instance" "west_instance" {
  provider      = aws.west
  ami           = "ami-07fdf51168766b58a" 
  instance_type = "t3.micro"

  tags = {
    Name = "EC2-West"
  }
}