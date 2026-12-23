
# AWS Infrastructure Foundations

**Designing secure, scalable and cost-conscious AWS infrastructure using Terraform.**

[![AWS](https://img.shields.io/badge/AWS-Cloud%20Infrastructure-FF9900?logo=amazonaws&logoColor=white)](https://aws.amazon.com/)
[![Terraform](https://img.shields.io/badge/Terraform-Infrastructure%20as%20Code-7B42BC?logo=terraform&logoColor=white)](https://www.terraform.io/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Status](https://img.shields.io/badge/Project-In%20Progress-yellow)]()

---

## 1. Project Overview

AWS Infrastructure Foundations is a hands-on cloud engineering project focused on designing and managing AWS networking infrastructure using Terraform.

The project demonstrates how to build a segmented AWS network with public and private subnets, internet routing, and security controls.

It is designed to demonstrate practical infrastructure skills relevant to Junior Cloud Engineer, AWS Cloud Engineer, and Cloud Support Engineer roles.

## 2. Architecture

The infrastructure follows a segmented network design that separates public and private resources.

```mermaid
flowchart TB
    Internet(("INTERNET"))

    subgraph AWS["AMAZON WEB SERVICES"]
        subgraph VPC["VPC - 10.0.0.0/16"]

            IGW["Internet Gateway"]

            subgraph PUBLIC["PUBLIC SUBNET - 10.0.1.0/24"]
                PRT["Public Route Table"]
                PublicInfo["Default route: 0.0.0.0/0"]
            end

            subgraph PRIVATE["PRIVATE SUBNET - 10.0.2.0/24"]
                PrivateRT["Private Route Table"]
                PrivateInfo["No direct internet route"]
            end

            SG["Web Security Group<br/>Inbound: HTTP TCP 80"]
        end
    end

    Internet <--> IGW
    PRT -->|"Default route via IGW"| IGW
    PUBLIC -.->|"Associated with"| PRT
    PRIVATE -.->|"Associated with"| PrivateRT
    SG -.->|"Security rules defined"| PUBLIC

    classDef internet fill:#dbeafe,stroke:#2563eb,color:#1e3a8a,stroke-width:2px
    classDef gateway fill:#fef3c7,stroke:#d97706,color:#92400e,stroke-width:2px
    classDef public fill:#dcfce7,stroke:#16a34a,color:#166534,stroke-width:2px
    classDef private fill:#ede9fe,stroke:#7c3aed,color:#5b21b5,stroke-width:2px

    class Internet internet
    class IGW gateway
    class PRT,PublicInfo,SG public
    class PrivateRT,PrivateInfo private
```

### Network Design Decisions

- Public subnet uses an Internet Gateway for internet routing.
- Private subnet has no direct internet route.
- Separate route tables control network traffic.
- Security group permits HTTP traffic on TCP port 80.
- No public SSH access is configured.
- NAT Gateway is excluded to avoid unnecessary recurring costs.

**Note:** This is an infrastructure design and configuration project. No EC2 instance or application server is currently deployed.

## 3. Infrastructure Components

| AWS Component | Purpose |
|---|---|
| Amazon VPC | Provides an isolated network |
| Public Subnet | Network segment with internet routing |
| Private Subnet | Network segment without direct internet routing |
| Internet Gateway | Provides internet connectivity to the public route |
| Route Tables | Control network traffic paths |
| Security Group | Controls permitted inbound and outbound traffic |
| Terraform | Automates infrastructure provisioning |

## 4. Security Design

Security considerations implemented in this project:

- Network segmentation using public and private subnets.
- No inbound SSH rule.
- HTTP ingress restricted to TCP port 80.
- Separate routing configurations.
- No hardcoded AWS credentials.
- Terraform state and sensitive variable files excluded from Git.
- Infrastructure resources tagged for project identification.

## 5. Technology Stack

- Amazon Web Services (AWS)
- Terraform
- Git and GitHub
- Linux
- TCP/IP and Networking
- Infrastructure as Code (IaC)

## 6. Repository Structure

```text
aws-infrastructure-foundations/
│
├── terraform/
│   ├── main.tf
│   ├── providers.tf
│   ├── versions.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── .terraform.lock.hcl
│
├── docs/
│   ├── architecture.md
│   └── deployment-guide.md
│
├── troubleshooting/
│   ├── incident-01-network-connectivity.md
│   └── incident-02-outbound-connectivity.md
│
├── .gitignore
├── README.md
└── LICENSE
```

## 7. Terraform Validation

### Prerequisites

- Terraform installed.
- AWS CLI installed.
- AWS credentials configured for deployment planning.

### Initialize Terraform

```bash
cd terraform
terraform init
```

### Format configuration

```bash
terraform fmt -recursive
```

### Validate configuration

```bash
terraform validate
```

### Review infrastructure plan

```bash
terraform plan
```

Always review the proposed infrastructure changes before deployment.

**Important:** `terraform plan` previews proposed changes. It does not create AWS resources.

## 8. Cost Awareness

This project is designed with cost-conscious infrastructure decisions.

Currently excluded:

- NAT Gateway
- Application Load Balancer
- Always-running EC2 instances

The VPC networking resources in the current configuration generally have no hourly charge, but deployment-related charges, such as data transfer, may apply depending on usage.

Always review AWS pricing before deploying additional services.

## 9. Troubleshooting and Engineering Documentation

The repository includes documented troubleshooting scenarios covering:

- Network connectivity investigation.
- EC2 outbound connectivity investigation.

These are learning scenarios, not claims of verified production incidents.

The goal is to develop structured troubleshooting, root-cause analysis, and technical documentation skills.

## 10. Project Status

**Current stage:** Infrastructure configuration and documentation.

| Activity | Status |
|---|---|
| AWS provider configuration | Completed |
| VPC and subnet configuration | Completed |
| Internet Gateway and routing | Completed |
| Security group configuration | Completed |
| Terraform validation | Completed |
| Architecture documentation | Completed |
| Troubleshooting documentation | Completed |
| Live AWS deployment | Not yet completed |

Project status will be updated as additional implementation and testing are completed.

## 11. Engineering Goals

This project demonstrates practical understanding of:

- AWS networking and infrastructure design.
- Terraform and Infrastructure as Code.
- Public and private network segmentation.
- Routing and traffic control.
- Cloud security fundamentals.
- Infrastructure validation.
- Troubleshooting methodology.
- Cost-conscious cloud architecture.
- Technical documentation.

## 12. About Me

I'm an aspiring Junior Cloud Engineer focused on building practical skills in cloud infrastructure, AWS services, automation, and troubleshooting.

My current learning and project interests include:

- AWS Cloud Infrastructure
- Terraform and Infrastructure as Code
- Linux System Administration
- Networking and Security
- Docker and Containerization
- Bash and Python Automation

My goal is to grow into a skilled Cloud and Platform Engineer by building practical projects and solving real infrastructure problems.

## 13. Contact

- **GitHub:** [ahmad-cloud1](https://github.com/ahmad-cloud1)
- **LinkedIn:** [Add your LinkedIn profile URL]
- **Email:** [Add your professional email]
- **Location:** Nigeria
- **Career Interests:** Junior Cloud Engineer | AWS Cloud Engineer | Cloud Support Engineer

---

*Building practical cloud engineering skills, one project at a time.*
