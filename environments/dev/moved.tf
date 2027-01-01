moved {
  from = aws_vpc.vpc
  to   = module.networking.aws_vpc.vpc
}

moved {
  from = aws_subnet.public
  to   = module.networking.aws_subnet.public
}

moved {
  from = aws_subnet.private
  to   = module.networking.aws_subnet.private
}

moved {
  from = aws_internet_gateway.igw
  to   = module.networking.aws_internet_gateway.igw
}

moved {
  from = aws_eip.nat
  to   = module.networking.aws_eip.nat
}

moved {
  from = aws_nat_gateway.nat
  to   = module.networking.aws_nat_gateway.nat
}

moved {
  from = aws_route_table.public
  to   = module.networking.aws_route_table.public
}

moved {
  from = aws_route_table.private
  to   = module.networking.aws_route_table.private
}

moved {
  from = aws_route.public_internet
  to   = module.networking.aws_route.public_internet
}

moved {
  from = aws_route.private_internet
  to   = module.networking.aws_route.private_internet
}

moved {
  from = aws_route_table_association.public
  to   = module.networking.aws_route_table_association.public
}

moved {
  from = aws_route_table_association.private
  to   = module.networking.aws_route_table_association.private
}