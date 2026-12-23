## Architecture

This project implements a segmented AWS network using Terraform.
The architecture separates public and private network resources
and controls internet access through route tables.

```mermaid
flowchart LR
    Internet(("INTERNET"))

    subgraph AWS["AWS CLOUD"]
        subgraph VPC["VPC - 10.0.0.0/16"]

            IGW["Internet Gateway"]

            subgraph PUBLIC["PUBLIC SUBNET - 10.0.1.0/24"]
                PRT["Public Route Table"]
                SG["Web Security Group<br/>HTTP - TCP 80"]
            end

            subgraph PRIVATE["PRIVATE SUBNET - 10.0.2.0/24"]
                PRIVRT["Private Route Table<br/>No Internet Route"]
            end
        end
    end

    Internet <--> IGW
    IGW --> PRT
    PRT --> PUBLIC
    PRIVRT -.->|"No direct internet access"| Internet

    classDef internet fill:#e0f2fe,stroke:#0284c7,color:#075985,stroke-width:2px
    classDef gateway fill:#fef3c7,stroke:#d97706,color:#92400e,stroke-width:2px
    classDef public fill:#dcfce7,stroke:#16a34a,color:#166534,stroke-width:2px
    classDef private fill:#ede9fe,stroke:#7c3aed,color:#5b21b6,stroke-width:2px

    class Internet internet
    class IGW gateway
    class PRT,SG public
    class PRIVRT private
