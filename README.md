# \# AWS Infrastructure Foundations

#

# \*\*A Terraform-based AWS infrastructure project focused on secure networking, infrastructure automation, and cloud engineering fundamentals.\*\*

#

# \[!\[Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform)](https://www.terraform.io/)

# \[!\[AWS](https://img.shields.io/badge/AWS-Cloud-FF9900?logo=amazonaws)](https://aws.amazon.com/)

# \[!\[Status](https://img.shields.io/badge/Status-In%20Progress-yellow)]()

#

# \## Project Overview

#

# This project demonstrates how to design and manage a segmented AWS network using Terraform.

#

# It provisions the foundation for a cloud environment with public and private subnets, controlled routing, and security group rules.

#

# The goal is to demonstrate practical skills relevant to Junior Cloud Engineer and Cloud Support Engineer roles.

#

# \## Architecture

#

# ```mermaid

# flowchart TB

# &#x20;   Internet((Internet))

# &#x20;   IGW\[Internet Gateway]

# &#x20;   VPC\[VPC: 10.0.0.0/16]

#

# &#x20;   Internet <--> IGW

# &#x20;   IGW <--> PublicRT\[Public Route Table]

# &#x20;   PublicRT --> PublicSubnet\[Public Subnet<br/>10.0.1.0/24]

#

# &#x20;   VPC --> PublicSubnet

# &#x20;   VPC --> PrivateSubnet\[Private Subnet<br/>10.0.2.0/24]

#

# &#x20;   PrivateSubnet --> PrivateRT\[Private Route Table]

# &#x20;   PublicSubnet --> WebSG\[Web Security Group<br/>HTTP: TCP 80]

# ```

#

# \## Infrastructure Components

#

# | Component | Purpose |

# |---|---|

# | Amazon VPC | Isolated AWS network |

# | Public subnet | Network segment with internet routing |

# | Private subnet | Network segment without direct internet routing |

# | Internet Gateway | Internet connectivity for public subnet |

# | Route tables | Control network traffic paths |

# | Security group | Controls allowed inbound and outbound traffic |

# | Terraform | Infrastructure as Code |

#

# \## Security Design

#

# \- No public SSH access.

# \- HTTP access permitted on TCP port 80.

# \- Public and private network segmentation.

# \- Separate route tables for network control.

# \- No hardcoded AWS credentials.

# \- NAT Gateway excluded to avoid unnecessary recurring costs.

#

# \## Technology Stack

#

# \- Amazon Web Services (AWS)

# \- Terraform

# \- Git and GitHub

# \- Linux

# \- Networking fundamentals

#

# \## Repository Structure

#

# ```text

# aws-infrastructure-foundations/

# ├── terraform/

# │   ├── providers.tf

# │   ├── versions.tf

# │   ├── variables.tf

# │   ├── main.tf

# │   └── outputs.tf

# ├── docs/

# │   └── architecture.md

# ├── troubleshooting/

# ├── README.md

# └── LICENSE

# ```

#

# \## How to Validate

#

# Requirements:

# \- Terraform installed

# \- AWS provider downloaded through Terraform initialization

#

# Run:

#

# ```bash

# cd terraform

# terraform init

# terraform fmt

# terraform validate

# terraform plan

# ```

#

# Review the plan before considering deployment. `terraform plan` does not provision resources.

#

# \## Cost Awareness

#

# This project avoids NAT Gateway, load balancers, and always-running EC2 instances in its current scope.

#

# AWS charges may apply if infrastructure is deployed. Review the AWS pricing for any additional services before deployment.

#

# \## Project Status

#

# \*\*Current stage:\*\* Network infrastructure configuration and documentation.

#

# The Terraform configuration is being developed and validated. Live AWS deployment and testing will be documented separately when completed.

#

# \## Engineering Goals

#

# This project is designed to demonstrate:

#

# \- Infrastructure as Code

# \- AWS networking and subnet design

# \- Routing and traffic control

# \- Cloud security fundamentals

# \- Terraform configuration and validation

# \- Technical documentation

# \- Cost-conscious infrastructure decisions

#

# \## Author

#

# \*\*Junior Cloud Engineer\*\*

#

# GitHub: \[ahmad-cloud1](https://github.com/ahmad-cloud1)
