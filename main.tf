# Main Terraform configuration file
# Resources have been modularized into separate files:
# - providers.tf: AWS provider configuration
# - vpc.tf: VPC, subnets (public/private), gateways, and routing (public/private route tables)
# - security_groups.tf: Security groups
# - instances.tf: EC2 instances (public with nginx, private)
# - api_gateway.tf: API Gateway with public endpoint
# - outputs.tf: Output values (public EC2 IP/DNS, API Gateway URL)
# - variable.tf: Input variables
