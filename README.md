
## Architecture

The infrastructure uses a segmented AWS network with separate public and private subnets.

```mermaid
flowchart TB
    Internet((Internet))

    subgraph AWS["AWS Cloud"]
        subgraph VPC["VPC - 10.0.0.0/16"]
            IGW["Internet Gateway"]

            subgraph PUBLIC["Public Subnet - 10.0.1.0/24"]
                PublicRT["Public Route Table"]
                WebSG["Web Security Group<br/>HTTP TCP 80"]
            end

            subgraph PRIVATE["Private Subnet - 10.0.2.0/24"]
                PrivateRT["Private Route Table<br/>No direct internet route"]
            end
        end
    end

    Internet <--> IGW
    IGW --> PublicRT
    PublicRT --> WebSG
    PrivateRT -.->|No internet route| Internet
```

**Network design decisions:**
- Public subnet has a default route through the Internet Gateway.
- Private subnet has no direct internet route.
- Security group permits HTTP traffic on TCP port 80.
- No SSH inbound rule is configured.
