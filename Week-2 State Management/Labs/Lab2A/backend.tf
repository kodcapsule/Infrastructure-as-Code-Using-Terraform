# Step 5 of the lab: uncomment this block AFTER the bucket and table exist,
# then run `terraform init -migrate-state`.
#
# Note: DynamoDB-based locking is deprecated in newer Terraform releases in
# favour of S3 native locking (`use_lockfile = true`), which Lab 2B uses.
#
# terraform {
#   backend "s3" {
#     bucket         = "s3-state-backend-terraform-lab-101"
#     key            = "env/prod/terraform.tfstate"
#     region         = "us-east-1"
#     encrypt        = true
#     dynamodb_table = "terraform-lock-table"
#   }
# }
