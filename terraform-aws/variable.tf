variable "region" {
	description = "AWS region"
	default  = "ap-south-1"
	}


variable "instance_type" {
	description = "EC2 instance type"
	default	    = "t3.micro"
	}
	
	
variable "bucket_name1" {
	description = "S3 bucket name"
	default		= "mahesh-terraform-bucket-77023"
	}


variable "environment"	{
	description = "Environment name"
	default	    = "development"
	}

