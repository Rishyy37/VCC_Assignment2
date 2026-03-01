# AWS Cloud Computing Assignment

## Objective

Set up a Virtual Machine in AWS, implement Auto Scaling based on CPU utilization, and configure security measures including IAM roles and firewall rules.

---

# 🏗 Architecture Overview

Components Used:

- Amazon EC2 (Virtual Machine)
- Auto Scaling Group
- Launch Template
- Amazon CloudWatch (CPU Monitoring)
- IAM (Identity and Access Management)
- Security Groups (Firewall)
- VPC

---

# 🚀 Step 1: EC2 Instance Creation

1. Go to AWS Console → EC2 → Launch Instance
2. Select Amazon Linux 2023 AMI
3. Choose instance type: t2.micro
4. Create key pair and download .pem file
5. Configure Security Group:
   - Allow SSH (Port 22) from My IP
   - Allow HTTP (Port 80) from Anywhere
6. Launch Instance

Connect using:
ssh -i keyname.pem ec2-user@<Public-IP>

---

# ⚙ Step 2: Install Web Server (Manual Testing)

sudo yum update -y
sudo yum install httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd

---

# 📈 Step 3: Auto Scaling Configuration

1. Create Launch Template
   - Same AMI and instance type
   - Attach Security Group
   - Add user-data script

2. Create Auto Scaling Group
   - Min: 1
   - Desired: 1
   - Max: 3
   - Select 2 subnets

3. Configure Scaling Policy
   - Target Tracking
   - Metric: Average CPU Utilization
   - Target Value: 50%

Result:
If CPU > 50% → New instance launches  
If CPU < 50% → Instance terminates

---

# 🔐 Step 4: Security Configuration

## IAM User

Created user:
cloud-assignment-user

Policy attached:
AmazonEC2ReadOnlyAccess

## IAM Role

Created EC2 role with custom policy (see iam-policy.json)

## Security Group Rules

Inbound:
- SSH (22) → My IP only
- HTTP (80) → 0.0.0.0/0

Outbound:
- Allow all (default)

---

# 📊 Monitoring

Amazon CloudWatch monitors CPU metrics and triggers scaling policies.

---

# 📂 Repository Files

- README.md
- user-data-script.sh
- iam-policy.json

---

# ✅ Conclusion

Successfully implemented:

✔ EC2 Instance  
✔ Auto Scaling based on CPU  
✔ IAM roles and restricted access  
✔ Firewall configuration  
✔ CloudWatch monitoring  
