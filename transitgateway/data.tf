data "aws_vpc" "default" {
  for_each = toset(var.transit_gateway_attachment[*].vpc_name)
  tags = {
    Name = each.key
  }
}

data "aws_subnet" "default" {
  for_each = toset(flatten(var.transit_gateway_attachment[*].subnet_names[*]))
  tags = {
    Name = each.key
  }
}


