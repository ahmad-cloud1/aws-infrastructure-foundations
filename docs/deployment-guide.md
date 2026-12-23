\# Deployment Guide — AWS Infrastructure Foundations



\## 1. Prerequisites



Before deployment, ensure you have:



\- An AWS account.

\- AWS CLI v2 installed.

\- Terraform installed.

\- Git installed.

\- AWS credentials configured locally.



\## 2. Configure AWS Credentials



Run:



```bash

aws configure

```



Verify your identity:



```bash

aws sts get-caller-identity --region eu-west-2

```



\## 3. Initialize Terraform



Navigate to the Terraform directory:



```bash

cd terraform

```



Initialize the working directory:



```bash

terraform init

```



\## 4. Validate Configuration



```bash

terraform fmt

terraform validate

```



\## 5. Review Infrastructure Changes



```bash

terraform plan

```



Review all proposed resources before deployment.



\## 6. Deploy Infrastructure



Only after reviewing the plan, costs, and required permissions:



```bash

terraform apply

```



Terraform will request confirmation before creating resources.



\## 7. Inspect Outputs



After successful deployment:



```bash

terraform output

```



\## 8. Clean Up Resources



When the infrastructure is no longer needed:



```bash

terraform destroy

```



Review the destruction plan and confirm only when you are sure the resources are safe to remove.



\## 9. Security Recommendations



\- Never commit AWS access keys or secret keys.

\- Use least-privilege IAM permissions.

\- Avoid exposing SSH to the public internet.

\- Review security group and network ACL rules.

\- Protect Terraform state files because they may contain sensitive information.



\## 10. Cost Management



This project intentionally excludes NAT Gateway, EC2 instances, and load balancers in its current scope.



Review AWS pricing before deploying any additional services.



