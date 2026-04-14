resource "bytepluscc_vpc_vpc" "main" {
  vpc_name              = "${var.name_prefix}-vpc"
  description           = "VPC for ${var.name_prefix} VKE sample"
  cidr_block            = var.vpc_cidr
  support_ipv_4_gateway = true
  project_name          = var.project_name
  tags                  = local.common_tags
}

resource "bytepluscc_vpc_subnet" "subnet_1a" {
  vpc_id      = bytepluscc_vpc_vpc.main.vpc_id
  zone_id     = var.zone_1a
  subnet_name = "${var.name_prefix}-subnet-1a"
  description = "Primary subnet in ${var.zone_1a}"
  cidr_block  = var.subnet_1a_cidr
  tags        = local.common_tags
}

resource "bytepluscc_vpc_subnet" "subnet_1b" {
  vpc_id      = bytepluscc_vpc_vpc.main.vpc_id
  zone_id     = var.zone_1b
  subnet_name = "${var.name_prefix}-subnet-1b"
  description = "Secondary subnet in ${var.zone_1b}"
  cidr_block  = var.subnet_1b_cidr
  tags        = local.common_tags
}

resource "bytepluscc_natgateway_ngw" "main" {
  vpc_id           = bytepluscc_vpc_vpc.main.vpc_id
  subnet_id        = bytepluscc_vpc_subnet.subnet_1a.subnet_id
  nat_gateway_name = "${var.name_prefix}-nat-gw"
  description      = "Public NAT gateway for ${var.name_prefix}"
  network_type     = "internet"
  billing_type     = 2
  spec             = var.nat_gateway_spec
  project_name     = var.project_name
  tags             = local.common_tags
}

resource "bytepluscc_vpc_eip" "nat" {
  name          = "${var.name_prefix}-nat-eip"
  description   = "EIP for ${var.name_prefix} NAT gateway"
  isp           = "BGP"
  billing_type  = 3
  bandwidth     = var.nat_eip_bandwidth
  project_name  = var.project_name
  instance_id   = bytepluscc_natgateway_ngw.main.nat_gateway_id
  instance_type = "Nat"
  direct_mode   = true
  tags          = local.common_tags
}

resource "bytepluscc_natgateway_snatentry" "vpc_egress" {
  nat_gateway_id  = bytepluscc_natgateway_ngw.main.nat_gateway_id
  eip_id          = bytepluscc_vpc_eip.nat.allocation_id
  snat_entry_name = "${var.name_prefix}-snat"
  source_cidr     = var.vpc_cidr
}
