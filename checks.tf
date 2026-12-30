check "vpc_dns_configuration_check" {
  assert {
    condition = (
      aws_vpc.vpc.enable_dns_support == true &&
      aws_vpc.vpc.enable_dns_hostnames == true
    )
    error_message = "VPC DNS configuration is not set correctly. Ensure that enable_dns_support and enable_dns_hostnames are both set to true."
  }
}


check "availability_zone_count" {
  assert {
    condition = (
      length(data.aws_availability_zones.available.names) >= 2
    )

    error_message = "The AWS region must have at least two available Availability Zones."
  }
}

check "subnet_count" {
  assert {
    condition = (
      length(aws_subnet.public) == 2 &&
      length(aws_subnet.private) == 2
    )

    error_message = "The network must contain two public and two private subnets."
  }
}

check "multi_az_configuration" {
  assert {
    condition = (
      length(distinct([
        for subnet in aws_subnet.public :
        subnet.availability_zone
      ])) >= 2 &&
      length(distinct([
        for subnet in aws_subnet.private :
        subnet.availability_zone
      ])) >= 2
    )

    error_message = "Public and private subnets must span at least two Availability Zones."
  }
}