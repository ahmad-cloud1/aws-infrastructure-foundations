## Architecture

```mermaid
flowchart TD
    Internet((Internet))
    IGW[Internet Gateway]
    VPC[VPC 10.0.0.0/16]
    PublicRT[Public Route Table]
    PublicSubnet[Public Subnet 10.0.1.0/24]
    PrivateRT[Private Route Table]
    PrivateSubnet[Private Subnet 10.0.2.0/24]
    WebSG[Web Security Group - HTTP 80]

    Internet --> IGW
    IGW --> PublicRT
    PublicRT --> PublicSubnet
    VPC --> PublicSubnet
    VPC --> PrivateSubnet
    PrivateSubnet --> PrivateRT
    PublicSubnet --> WebSG
