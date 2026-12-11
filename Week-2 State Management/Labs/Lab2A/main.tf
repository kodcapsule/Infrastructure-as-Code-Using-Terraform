
# EC2 instance using the latest Amazon Linux 2023 AMI.

data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux_2023.id
  instance_type = var.instance_type

  metadata_options {
    http_tokens = "required" # enforce IMDSv2
  }

  root_block_device {
    encrypted = true
  }

  tags = {
    Name = "Terraform-Lab-Instance"
  }
}

# =================== S3 and DynamoDB backend configuration ===================


# aws s3 bucket to store the terraform state file


resource "aws_s3_bucket" "s3-backend" {

  bucket = "s3-state-backend-terraform-lab-101"
  lifecycle {
    prevent_destroy = true
  }

}


resource "aws_s3_bucket_versioning" "s3-bucket_ver" {
  bucket = aws_s3_bucket.s3-backend.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "s3_backend" {
  bucket = aws_s3_bucket.s3-backend.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }


}


resource "aws_s3_bucket_public_access_block" "s3_backend" {
  bucket                  = aws_s3_bucket.s3-backend.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}







# DynamoDB Table for state locking
resource "aws_dynamodb_table" "dynamodb_lock" {
  name         = "terraform-lock-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}