# ☁️ AWS DevOps Scripts — Learning Journey

![Bash](https://img.shields.io/badge/Shell-Bash-green?style=flat-square&logo=gnu-bash)
![AWS](https://img.shields.io/badge/Cloud-AWS-orange?style=flat-square&logo=amazon-aws)
![DevOps](https://img.shields.io/badge/DevOps-Automation-blue?style=flat-square)
![Author](https://img.shields.io/badge/Author-S.Venkata%20Ramana-purple?style=flat-square)

A collection of **real-world AWS automation scripts** built while learning DevOps — from beginner Bash scripting to production-grade AWS resource management with SNS alerting.

---

## 📁 Repository Structure

```
📦 repo
 ┣ 📂 day-14/
 ┃ ┗ 📜 aws_resource_tool.sh     # AWS Resource Lister with SNS Alerts (v3.0)
 ┣ 📜 hello.sh                   # First Bash script — the beginning of the journey
 ┗ 📜 README.md
```

---

## 📌 Scripts Overview

### 🔧 day-14/aws_resource_tool.sh
> Production-ready AWS Resource Lister with SNS email alerts

- Lists resources across **14 AWS services** with one command
- Sends **real-time SNS alerts** on success ✅ or failure ❌
- Validates AWS CLI and credentials before execution
- Clean `--output table` format

**Supported Services:**

| Service | What it Lists |
|---|---|
| `ec2` | EC2 Instances |
| `rds` | RDS Database Instances |
| `s3` | S3 Buckets |
| `cloudfront` | CloudFront Distributions |
| `vpc` | Virtual Private Clouds |
| `iam` | IAM Users |
| `route53` | Route53 Hosted Zones |
| `cloudwatch` | CloudWatch Alarms |
| `cloudformation` | CloudFormation Stacks |
| `lambda` | Lambda Functions |
| `sns` | SNS Topics |
| `sqs` | SQS Queues |
| `dynamodb` | DynamoDB Tables |
| `ebs` | EBS Volumes |

**Usage:**
```bash
chmod +x day-14/aws_resource_tool.sh
./day-14/aws_resource_tool.sh <region> <service>

# Examples
./day-14/aws_resource_tool.sh us-east-1 ec2
./day-14/aws_resource_tool.sh ap-south-1 s3
./day-14/aws_resource_tool.sh us-east-1 lambda
```

---

### 👋 hello.sh
> My very first Bash script — where the DevOps journey began!

```bash
chmod +x hello.sh
./hello.sh
```

---

## ⚙️ Prerequisites

### 1. Install AWS CLI
```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o awscliv2.zip
unzip awscliv2.zip
sudo ./aws/install
aws --version
```

### 2. Configure AWS CLI
```bash
aws configure
# Enter: Access Key ID, Secret Access Key, Region, Output format
```

### 3. Set Your SNS Topic ARN
Open `day-14/aws_resource_tool.sh` and update:
```bash
SNS_TOPIC_ARN="arn:aws:sns:us-east-1:YOUR_ACCOUNT_ID:YOUR_TOPIC_NAME"
```

---

## 🔐 IAM Permissions Required

```json
{
  "Effect": "Allow",
  "Action": [
    "ec2:Describe*",
    "rds:Describe*",
    "s3:ListBuckets",
    "cloudfront:ListDistributions",
    "iam:ListUsers",
    "route53:ListHostedZones",
    "cloudwatch:DescribeAlarms",
    "cloudformation:DescribeStacks",
    "lambda:ListFunctions",
    "sns:ListTopics",
    "sns:Publish",
    "sqs:ListQueues",
    "dynamodb:ListTables"
  ],
  "Resource": "*"
}
```

---

## 🗺️ My DevOps Learning Roadmap

- [x] Bash Scripting Basics (`hello.sh`)
- [x] AWS CLI + Resource Automation (`day-14`)
- [x] AWS SNS Alerting Integration
- [ ] CI/CD Pipeline with Jenkins + GitHub Actions
- [ ] Kubernetes on AWS EKS
- [ ] Terraform Infrastructure as Code
- [ ] Prometheus + Grafana Monitoring

---

## 👨‍💻 Author

**S. Venkata Ramana**
DevOps Engineer | AWS | Kubernetes | Terraform | CI/CD | Bengaluru

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue?style=flat-square&logo=linkedin)](https://linkedin.com/in/venkata-ramana-sanga-176936401)
[![GitHub](https://img.shields.io/badge/GitHub-Follow-black?style=flat-square&logo=github)](https://github.com/venkata-ramana)

---

> ⭐ Star this repo if it helped you — and follow for more DevOps scripts!
