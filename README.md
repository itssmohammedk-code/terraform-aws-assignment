# AWS Infrastructure Assignments with Terraform

This repository contains **7 hands-on Terraform assignments** that demonstrate how to provision and manage AWS infrastructure using **Infrastructure as Code (IaC)**. Each assignment focuses on a specific AWS service while following Terraform best practices such as modularity, reusable code, and state management.

## Project Overview

The repository is organized into separate assignments, each with its own Terraform configuration and state. This approach keeps every project independent while allowing related assignments to reuse existing infrastructure through **Terraform Remote State**.

## Project Structure

```text
terraform-aws-assignments/
│
├── Assignment1_EC2/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── provider.tf
│   └── terraform.tfvars
│
├── Assignment2_S3/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── provider.tf
│
├── Assignment3_VPC/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── provider.tf
│
├── Assignment4_SecurityGroup/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── provider.tf
│
├── Assignment5_Lambda/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── lambda.js
│   └── lambda.zip
│
├── Assignment6_ElasticIP/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── provider.tf
│
├── Assignment7_CloudWatch/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── provider.tf
│
├── .gitignore
├── README.md
└── LICENSE
```

> **Note:** The exact file structure may vary slightly depending on your implementation.

---

## Assignments

### Assignment 1 – EC2 Instance

- Launches an Ubuntu EC2 instance
- Configures AWS provider
- Outputs the Instance ID and Public IP

### Assignment 2 – Amazon S3

- Creates a private S3 bucket
- Enables bucket versioning
- Uses Terraform variables and outputs

### Assignment 3 – Custom VPC

Creates a networking environment consisting of:

- Custom VPC
- Public subnet
- Private subnet
- Internet Gateway
- Route Table
- Route Table Association

### Assignment 4 – Security Group

- Creates a Security Group
- Allows SSH access
- Attaches the Security Group to the EC2 instance
- Retrieves the EC2 Instance ID using **terraform_remote_state**

### Assignment 5 – AWS Lambda

- Creates an IAM Role
- Attaches the required IAM policies
- Packages a Node.js Lambda function
- Deploys the Lambda function using Terraform

### Assignment 6 – Elastic IP

- Allocates an Elastic IP
- Associates the Elastic IP with the EC2 instance
- Retrieves the EC2 Instance ID using **terraform_remote_state**

### Assignment 7 – CloudWatch Alarm

- Creates a CPU Utilization CloudWatch Alarm
- Monitors the EC2 instance
- Uses **terraform_remote_state** to retrieve the EC2 Instance ID

---

# Terraform Remote State

Assignments **4**, **6**, and **7** depend on the EC2 instance created in **Assignment 1**.

Instead of manually copying the EC2 Instance ID or hardcoding resource values, these assignments use Terraform's **`terraform_remote_state`** data source to read outputs from Assignment 1.

This demonstrates a common Terraform best practice for sharing infrastructure information across independent projects while keeping configurations modular and reusable.

---

# Getting Started

Clone the repository:

```bash
git clone https://github.com/itssmohammedk-code/terraform-aws-assignment-main.git
```

Navigate to any assignment:

```bash
cd Assignment1_EC2
```

Initialize Terraform:

```bash
terraform init
```

Review the execution plan:

```bash
terraform plan
```

Apply the configuration:

```bash
terraform apply
```

---

# Assignment Dependencies

| Assignment | Dependency |
|------------|------------|
| Assignment1_EC2 | None |
| Assignment2_S3 | None |
| Assignment3_VPC | None |
| Assignment4_SecurityGroup | Assignment1_EC2 |
| Assignment5_Lambda | None |
| Assignment6_ElasticIP | Assignment1_EC2 |
| Assignment7_CloudWatch | Assignment1_EC2 |

---

# Security Best Practices

The following files are intentionally excluded using `.gitignore`:

- Terraform state files (`*.tfstate`)
- Backup state files
- `.terraform/`
- Private key files (`*.pem`)
- Sensitive variable files

This helps prevent accidental exposure of infrastructure state and credentials.

---

# Technologies Used

- Terraform
- AWS EC2
- AWS VPC
- AWS S3
- AWS Lambda
- AWS IAM
- AWS CloudWatch
- AWS Elastic IP

---

# Author

**Mohammed Khan**

Terraform & AWS Infrastructure Projects