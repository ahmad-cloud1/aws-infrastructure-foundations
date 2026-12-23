\# Incident 02 — EC2 Outbound Connectivity Failure



\*\*Category:\*\* AWS Networking  

\*\*Severity:\*\* Medium  

\*\*Environment:\*\* AWS VPC  

\*\*Status:\*\* Practical troubleshooting scenario



\## 1. Incident Summary



An EC2 instance cannot connect to external websites or download software packages.



The objective is to identify why outbound internet connectivity is failing.



\## 2. Symptoms



\- Package installation fails.

\- External websites cannot be reached.

\- The EC2 instance is running.

\- Internal network communication may still work.



\## 3. Investigation Process



Check the following:



1\. Confirm the EC2 instance is running.

2\. Identify whether it is in a public or private subnet.

3\. Check the instance's public IP address.

4\. Inspect the associated route table.

5\. Check the default route (`0.0.0.0/0`).

6\. Confirm the Internet Gateway is attached to the VPC.

7\. Review security group outbound rules.

8\. Review network ACL rules.

9\. Test DNS resolution and connectivity separately.



\## 4. Possible Root Causes



\- Missing public IP address.

\- Missing default route.

\- Internet Gateway not attached.

\- Security group outbound restrictions.

\- Network ACL blocking traffic.

\- DNS resolution failure.

\- Private subnet without a NAT Gateway or another approved egress path.



\## 5. Resolution



The correction depends on the subnet design.



For a public subnet, ensure the instance has a public IPv4 address and its route table directs internet-bound traffic to an Internet Gateway.



For a private subnet, provide an approved outbound connectivity solution, such as a NAT Gateway, if internet access is required.



Do not make a private subnet public simply to fix an outbound connectivity issue.



\## 6. Lessons Learned



Internet connectivity requires more than an EC2 instance being in the running state.



Routing, addressing, security rules, and DNS must all work correctly.



\## 7. Evidence



This is a documented troubleshooting scenario, not a claim of a verified production incident.



Practical test results will be added after testing.



