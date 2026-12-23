\# AWS Infrastructure Foundations — Architecture



\## 1. Project Overview



This project demonstrates the design and provisioning of a secure AWS network infrastructure using Terraform.



It focuses on infrastructure automation, network segmentation, routing, and security controls.



\## 2. Architecture Components



The infrastructure consists of:



\- \*\*Amazon VPC:\*\* Provides an isolated cloud network.

\- \*\*Public Subnet:\*\* Hosts resources that require controlled public internet access.

\- \*\*Private Subnet:\*\* Separates internal resources from direct internet access.

\- \*\*Internet Gateway:\*\* Provides internet connectivity for the public subnet.

\- \*\*Public Route Table:\*\* Routes internet-bound traffic through the Internet Gateway.

\- \*\*Private Route Table:\*\* Keeps private subnet traffic isolated from direct internet routing.

\- \*\*Security Group:\*\* Allows inbound HTTP traffic on TCP port 80 and permits outbound traffic.



\## 3. Network Design



| Component | CIDR |

|---|---|

| VPC | 10.0.0.0/16 |

| Public Subnet | 10.0.1.0/24 |

| Private Subnet | 10.0.2.0/24 |



The public and private subnets use separate route tables to control network traffic.



\## 4. Security Decisions



\- No public SSH access is configured.

\- HTTP traffic is permitted on port 80.

\- Private subnet resources have no direct internet route.

\- No credentials or secrets are stored in Terraform files.

\- A NAT Gateway is intentionally excluded to avoid unnecessary recurring costs.



\## 5. Cost Considerations



This design avoids NAT Gateway, load balancer, and always-running EC2 costs.



VPC networking components such as subnets, route tables, and Internet Gateways generally have no hourly charge, but deployed resources and data transfer may incur charges.



\## 6. Infrastructure Management



Terraform is used to define, validate, plan, provision, and manage the infrastructure.



The project is designed to be reproducible and maintainable through version-controlled configuration files.



\## 7. Current Scope and Limitations



This project currently defines the network foundation and web security group.



It does not yet deploy an EC2 application server or configure monitoring. Those capabilities can be added in later stages.



\*\*Project status:\*\* Terraform configuration and architecture documentation in progress.



