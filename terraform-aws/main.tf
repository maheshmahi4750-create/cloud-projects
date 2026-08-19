
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_security_group" "web_sg1" {
  name        = "terraform-web-sg-${var.environment}"
  description = "Security group for ${var.environment}"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Environment = var.environment
  }
}

resource "aws_instance" "web_server1" {
  ami                    = "ami-0ac7b260cf76d8865"
  instance_type          = var.instance_type
  key_name               = "my-first-key"
  vpc_security_group_ids = [aws_security_group.web_sg1.id]

  tags = {
    Name        = "terraform-web-server"
    Environment = var.environment
  }
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = var.bucket_name1

  tags = {
    Name        = "terraform-bucket"
    Environment = var.environment
  }
}









