output "ec2_public_ip"	{
	description = "Public IP of EC2 instance"
	value	= aws_instance.web_server1.public_ip
	}


output	"s3_bucket_name" {
	description = "Name of S3 bucket"
	value = aws_s3_bucket.my_bucket.id
	}


output	"security_group_id"	{
	description = "security Group ID"
	value = aws_security_group.web_sg1.id
	}
