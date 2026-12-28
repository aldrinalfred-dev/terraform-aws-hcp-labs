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