# AWS VPC Peering & Application Load Balancer (Terraform)

This repository demonstrates how to build an AWS infrastructure using Terraform that connects **two VPCs** via **VPC Peering** and configures an **Application Load Balancer (ALB)** to load-balance traffic to EC2 instances across both VPCs using **private IPs**.

It’s a real infrastructure-as-code (IaC) project that showcases networking, routing, and load balancing skills — ideal for portfolios, GitHub profiles, and interviews.

---

## 🏗️ Architecture Overview

This Terraform project provisions:

✔ Two AWS VPCs with distinct CIDRs (10.0.0.0/24 and 192.168.0.0/24)  
✔ Public subnets in multiple availability zones  
✔ VPC Peering connection between the two VPCs  
✔ Route tables for cross-VPC connectivity  
✔ Six EC2 web servers (three in each VPC) running Apache  
✔ Security groups allowing HTTP/SSH access  
✔ An Application Load Balancer (ALB) in VPC1  
✔ A target group in VPC1 configured with `target_type = "ip"`  
✔ Targets from both VPCs registered via private IPs over the peering link

The result:  
🖥 Access the ALB DNS and receive responses from servers across both VPCs.

---

## 📌 Requirements

Before using this project, make sure you have:

✔ Terraform CLI (v1.3+) installed  
✔ AWS CLI configured with permissions to manage VPC, EC2, and ALB  
✔ An active AWS account in **ap-south-1** region (Mumbai)

---

## 🚀 Deployment Instructions

### 1. Initialize Terraform

```bash
terraform init
```
