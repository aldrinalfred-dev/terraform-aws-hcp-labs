resource "aws_subnet" "public" {
  for_each = local.public_subnets

  vpc_id            = aws_vpc.vpc.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, each.value)
  availability_zone = data.aws_availability_zones.available.names[each.value - 1]

  map_public_ip_on_launch = false

  tags = {
    Name = "${var.vpc_name}-${each.key}"
    Tier = "Public"
  }
}

resource "aws_subnet" "private" {
  for_each = local.private_subnets

  vpc_id            = aws_vpc.vpc.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, each.value + 10)
  availability_zone = data.aws_availability_zones.available.names[each.value - 1]

  map_public_ip_on_launch = false

  tags = {
    Name = "${var.vpc_name}-${each.key}"
    Tier = "Private"
  }
}