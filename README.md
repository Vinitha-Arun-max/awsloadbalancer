
# AWS Load Balancer Terraform Project

This repository contains Terraform configurations to provision an **Application Load Balancer (ALB)** on AWS along with associated networking resources, EC2 instances, target groups, and routing.

---

## 🗂 Project Structure

| File / Directory | Description |
|-------------------|-------------|
| `main.tf`         | Core resources definitions (VPC, subnets, EC2, ALB, etc.) |
| `provider.tf`     | AWS provider configuration (region, credentials, etc.) |
| `var.tf`          | Input variable definitions |
| `.gitignore`      | Files and patterns to ignore (state, backups, credentials) |

---

## 🚀 Prerequisites

- Terraform (v1.x or above recommended)  
- AWS CLI / valid AWS credentials (access key & secret key or IAM role)  
- A key pair (public key) for EC2 access  
- IAM permissions to manage VPC, EC2, ELB, Security Groups, etc.

---

## ⚙️ Usage Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/Vinitha-Arun-max/awsloadbalancer.git
   cd awsloadbalancer
````

2. **Initialize Terraform**

   ```bash
   terraform init
   ```

3. **Plan to see what changes will occur**

   ```bash
   terraform plan -out=tfplan
   ```

4. **Apply the changes**

   ```bash
   terraform apply tfplan
   ```

5. **Destroy resources when done** (optional)

   ```bash
   terraform destroy
   ```

---

## 🧩 Key Components & Resources

* **VPC & Subnets**: Creates a VPC and subnets for your application and ALB
* **Security Groups**: Defines access rules for EC2 and ALB
* **EC2 Instance(s)**: Launches one or more EC2 instances in the VPC
* **Target Group**: Registers EC2 instances for HTTP traffic
* **Application Load Balancer (ALB)**: Distributes incoming HTTP traffic to EC2 instances
* **Health Checks**: Ensures only healthy instances receive traffic

---

## 🎯 Variables & Configuration

See `var.tf` for input variables. Common ones include:

| Variable              | Description                 | Default / Example                |
| --------------------- | --------------------------- | -------------------------------- |
| `aws_region`          | AWS region to deploy into   | `us-east-1`                      |
| `vpc_cidr`            | CIDR block for the VPC      | `10.0.0.0/16`                    |
| `public_subnet_cidrs` | List of public subnet CIDRs | `["10.0.1.0/24", "10.0.2.0/24"]` |
| `instance_ami`        | AMI ID for EC2 instance     | e.g. `ami-0c02fb55956c7d316`     |
| `instance_type`       | EC2 instance type           | `t2.micro`                       |
| `key_name`            | SSH key pair name for EC2   | `my-key`                         |

You can override defaults by creating a `terraform.tfvars` or passing `-var` flags.

---

## 🔐 Security & Best Practices

* **Do not commit** your private keys, `.tfstate`, or `.tfvars` containing secrets — `.gitignore` covers these.
* Use **remote state (S3 + DynamoDB)** for team collaboration and state locking.
* Use **least privilege IAM roles / policies** instead of full “admin” permissions.
* Enable **HTTPS / TLS** on your ALB if your application requires encryption.
* Use **health checks** and auto-scaling to ensure high availability.

---

## ✅ Troubleshooting & Common Errors

* `InvalidSubnet.Range`: Subnet’s CIDR must fall within the VPC’s CIDR
* `InvalidKeyPair.NotFound`: Ensure `key_name` matches an existing key in that region
* `InvalidTarget`: EC2 instance and target group must be in the same VPC
* `security groups are invalid`: Security Groups must belong to the same VPC as ALB / EC2
* IAM permission errors: Ensure your user/role allows required actions (VPC, EC2, ELB)
