# Lab 3A: Writing an AWS EC2 Terraform Module

Build a small reusable module that creates an EC2 instance, then call it from a root configuration that also stores its state remotely in S3.

## What you will build

```
LAB3A/
├── backend.tf      # S3 backend with native locking (use_lockfile)
├── providers.tf    # Terraform and AWS provider constraints
├── main.tf         # State bucket resources + the module call
├── variables.tf    # region, instance_type
├── outputs.tf      # re-exports the module outputs
└── modules/
    └── compute/    # the reusable EC2 module (see its README)
```

## Steps

1. **Create the state bucket first.** `backend.tf` points at `s3-state-backend-terraform-modules-lab3a`. Bucket names are global, so change it to a unique name. Comment out `backend.tf`, run `terraform init` and `terraform apply -target=aws_s3_bucket.s3-backend` (and the other bucket resources), then restore `backend.tf` and run `terraform init -migrate-state`.
2. **Read the module** in `modules/compute`: an Amazon Linux 2023 AMI data source, one `aws_instance`, an `instance_type` input and two outputs.
3. **Call the module** from `main.tf`:

   ```hcl
   module "compute" {
     source        = "./modules/compute"
     instance_type = var.instance_type
   }
   ```

4. **Run it:** `terraform init`, `terraform plan`, `terraform apply`.
5. **Check the outputs:** `instance_public_ip` and `instance_id`.
6. **Clean up:** `terraform destroy`. Empty the state bucket first if you want to destroy the bucket too.

## Notes

- The instance requires IMDSv2 and has an encrypted root volume.
- Terraform 1.10 or later is required for `use_lockfile`.
- The matching slides are linked from the repository README.
