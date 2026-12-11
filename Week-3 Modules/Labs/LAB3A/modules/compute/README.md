# compute module

Creates one EC2 instance using the latest Amazon Linux 2023 AMI.

## Usage

```hcl
module "compute" {
  source        = "./modules/compute"
  instance_type = "t3.micro"
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| `instance_type` | The type of instance to create | `string` | `"t3.micro"` |

## Outputs

| Name | Description |
|------|-------------|
| `instance_public_ip` | Public IP address of the EC2 instance |
| `instance_id` | ID of the EC2 instance |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.10.0 |
| aws | ~> 5.0 |
