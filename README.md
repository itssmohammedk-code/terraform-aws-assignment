# AWS Infrastructure Assignments with Terraform

Hey! This repository contains a series of 7 hands-on assignments I completed to practice Infrastructure as Code (IaC) using Terraform on AWS. 

Instead of writing one giant, messy configuration file, I broke down the infrastructure into modular, reusable components. 

## What's in here?

Each folder represents a specific assignment and contains its own independent Terraform state.

1. **Assignment1_EC2**: Deploys an Ubuntu EC2 instance.
2. **Assignment2_S3**: Creates a private, versioned S3 bucket.
3. **Assignment3_VPC**: Builds a custom VPC from scratch with public/private subnets and an Internet Gateway.
4. **Assignment4_SecurityGroup**: Configures a firewall (Security Group) and attaches it to the EC2 instance.
5. **Assignment5_Lambda**: Packages a Node.js script into a .zip file and deploys it as a serverless Lambda function with proper IAM roles.
6. **Assignment6_ElasticIP**: Allocates a static Elastic IP and associates it with the EC2 instance.
7. **Assignment7_CloudWatch**: Sets up a CPU utilization alarm for monitoring.

## How it works (The cool part)

Assignments 2, 3, and 5 are completely standalone. 

However, Assignments 4, 6, and 7 actually **depend** on Assignment 1. Instead of hardcoding instance IDs or putting everything in one file, I used the `terraform_remote_state` data source. This allows the later assignments to dynamically read the state file from Assignment 1 and attach their resources (like the Elastic IP or Security Group) directly to the running EC2 instance. 

## Usage

To run any of these, just navigate into the specific folder:

```bash
cd Assignment1_EC2
terraform init
terraform apply
```

*(Note: If you are running assignments 4, 6, or 7, make sure you deploy Assignment 1 first so the state file exists!)*

---
*Note: Sensitive files like `.pem` keys and local `.tfstate` files have been intentionally excluded via `.gitignore` following security best practices.*
