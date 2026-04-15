#!/bin/bash

###############################################################################
# Author: Ramana
# AWS Resource Automation Tool (ALL-IN-ONE)
# Version: v1.0
#
# This single script:
# 1. Installs AWS CLI (if not present)
# 2. Installs Git (if not present)
# 3. Verifies setup
# 4. Lists AWS resources
#
# Usage:
# ./aws_resource_tool.sh <aws_region> <aws_service>
#
# Example:
#./aws_resource_tool.sh us-east-1 ec2
# ./aws_resource_tool.sh us-east-1 ec2
###############################################################################

echo "======================================"
echo " AWS RESOURCE TOOL - RAMANA"
echo "======================================"

# -------------------------
# Detect OS
# -------------------------
if [ -f /etc/os-release ]; then
    source /etc/os-release
fi

# -------------------------
# Install Git if missing
# -------------------------
if ! command -v git &> /dev/null; then
    echo "Git not found. Installing..."
    if command -v yum &> /dev/null; then
        sudo yum install git -y
    else
        sudo apt update -y && sudo apt install git -y
    fi
fi

# -------------------------
# Install AWS CLI if missing
# -------------------------
if ! command -v aws &> /dev/null; then
    echo "AWS CLI not found. Installing AWS CLI v2..."

    sudo yum install unzip -y 2>/dev/null || sudo apt install unzip -y

    curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o awscliv2.zip
    unzip awscliv2.zip
    sudo ./aws/install

    rm -rf aws awscliv2.zip
fi

echo "AWS CLI Version:"
aws --version

# -------------------------
# Check arguments
# -------------------------
if [ $# -ne 2 ]; then
    echo "Usage: ./aws_resource_tool.sh <aws_region> <aws_service>"
    exit 1
fi

aws_region=$1
aws_service=$(echo "$2" | tr '[:upper:]' '[:lower:]')

# -------------------------
# Check AWS credentials
# -------------------------
aws sts get-caller-identity &> /dev/null
if [ $? -ne 0 ]; then
    echo "AWS not configured!"
    echo "Run: aws configure"
    exit 1
fi

echo "======================================"
echo "Region : $aws_region"
echo "Service: $aws_service"
echo "======================================"

# -------------------------
# AWS Resource Listing
# -------------------------
case $aws_service in

    ec2)
        echo "Listing EC2 Instances..."
        aws ec2 describe-instances --region "$aws_region"
        ;;

    rds)
        echo "Listing RDS Instances..."
        aws rds describe-db-instances --region "$aws_region"
        ;;

    s3)
        echo "Listing S3 Buckets..."
        aws s3api list-buckets
        ;;

    vpc)
        echo "Listing VPCs..."
        aws ec2 describe-vpcs --region "$aws_region"
        ;;

    iam)
        echo "Listing IAM Users..."
        aws iam list-users
        ;;

    route53)
        echo "Listing Route53 Hosted Zones..."
        aws route53 list-hosted-zones
        ;;

    cloudwatch)
        echo "Listing CloudWatch Alarms..."
        aws cloudwatch describe-alarms --region "$aws_region"
        ;;

    lambda)
        echo "Listing Lambda Functions..."
        aws lambda list-functions --region "$aws_region"
        ;;

    sns)
        echo "Listing SNS Topics..."
        aws sns list-topics --region "$aws_region"
        ;;

    sqs)
        echo "Listing SQS Queues..."
        aws sqs list-queues --region "$aws_region"
        ;;

    dynamodb)
        echo "Listing DynamoDB Tables..."
        aws dynamodb list-tables --region "$aws_region"
        ;;

    ebs)
        echo "Listing EBS Volumes..."
        aws ec2 describe-volumes --region "$aws_region"
        ;;

    *)
OB        echo "Invalid service"
OB        echo "Supported: ec2, rds, s3, vpc, iam, route53, cloudwatch, lambda, sns, sqs, dynamodb, ebs"
OB        exit 1
        ;;
esac

OBecho "======================================"
echo " TASK COMPLETED SUCCESSFULLY"
OBecho "======================================"
