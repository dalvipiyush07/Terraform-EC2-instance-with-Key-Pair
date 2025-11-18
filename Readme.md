# Terraform — EC2 instance with Key Pair (ap-south-1)

## Overview
This repository contains a minimal Terraform configuration to create an AWS EC2 instance in the ap-south-1 (Mumbai) region and register an existing SSH public key as an AWS Key Pair. The example uses an existing security group (created via the console) and demonstrates how to reference a local SSH public key so you can connect to the instance.

![](./img/overview.png)

## Files
- ec2.tf — Terraform configuration that provisions the EC2 instance and key pair.

## Prerequisites
1. Terraform (v1.x) installed and configured locally.
2. AWS CLI configured or environment variables set.
3. A local SSH public key file (e.g. ~/.ssh/id_rsa.pub).
4. An existing AWS security group.

## How to use
```bash
terraform init
terraform plan
terraform apply
```
![](./img/deploy.png)

SSH after creation:
```bash
ssh -i ~/.ssh/id_rsa ec2-user@<PUBLIC_IP>
```
![](./img/instace.png)

## Terraform configuration (ec2.tf)
```hcl
provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "deployer" {
  ami           = "ami-03695d52f0d883f65"
  instance_type = "t2.micro"

  vpc_security_group_ids = [aws_security_group.my-secure.id]

  key_name = aws_key_pair.deployer.key_name

  tags = {
    Name = "deployer"
  }
}

resource "aws_key_pair" "deployer" {
  key_name   = "deployer-key"
  public_key = file("~/.ssh/id_rsa.pub")
}
```

## Notes
- Replace AMI if outdated.
- Replace security group reference as needed.
![](./img/final.png)
