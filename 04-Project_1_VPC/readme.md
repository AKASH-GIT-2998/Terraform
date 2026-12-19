[DONE] Deploye a VPC & Public Subnet.

[DONE] Deploy an Internet Gateway & Associate it with the vpc.

[DONE] Setup a route table with a route to the IGW and associate with the subnet.

[DONE] Deploy an EC2 instance inside of the created subnet and Associate a public IP.

[DONE] Associate a security group that allows public ingress.

[DONE] Change the EC2 instance to use a publicly available NGINX AMI.

[DONE] Destroy everything


 Resources that are used in this project.
==========================================
aws_instance.web
aws_internet_gateway.my-igw
aws_route_table.pub-rt
aws_route_table_association.pub-ass-rt
aws_security_group.public_http_traffic
aws_subnet.public-subnet
aws_vpc.main
aws_vpc_security_group_egress_rule.outbound-traffic
aws_vpc_security_group_ingress_rule.[http, https, ssh]