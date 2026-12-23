\# Incident 01 — Network Connectivity Failure



\*\*Category:\*\* AWS Networking  

\*\*Severity:\*\* Medium  

\*\*Environment:\*\* AWS VPC  

\*\*Status:\*\* Practical troubleshooting scenario



\## 1. Incident Summary



An application hosted in an AWS public subnet cannot be reached from the internet.



The objective is to identify the possible networking misconfiguration and restore connectivity.



\## 2. Symptoms



\- The application is unavailable through its public IP.

\- The web server may be running.

\- Network connectivity needs investigation.



\## 3. Investigation Process



The following checks should be performed:



1\. Confirm the EC2 instance is running.

2\. Confirm the instance has a public IPv4 address.

3\. Inspect the subnet's associated route table.

4\. Confirm a default route (`0.0.0.0/0`) points to an Internet Gateway.

5\. Check that the Internet Gateway is attached to the correct VPC.

6\. Inspect security group inbound rules.

7\. Confirm TCP port 80 is allowed for HTTP.

8\. Check network ACL rules.

9\. Confirm the web server is running and listening on port 80.



\## 4. Possible Root Causes



\- Missing Internet Gateway.

\- Incorrect route table association.

\- Missing default route.

\- Missing public IP address.

\- Security group blocking HTTP.

\- Web server not running.



\## 5. Resolution



The actual resolution depends on the investigation findings.



For example, if the public route table is missing its default route, add a route directing `0.0.0.0/0` to the Internet Gateway.



If the security group blocks HTTP, permit inbound TCP port 80 from the intended client range.



\## 6. Lessons Learned



Troubleshooting should follow the network traffic path instead of randomly changing AWS settings.



A structured investigation reduces downtime and prevents unnecessary configuration changes.



\## 7. Evidence



This is a documented troubleshooting scenario, not a claim of a verified production incident.



Actual test results and screenshots will be added after practical testing.



