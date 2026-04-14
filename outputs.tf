output "vpc_id" {
  value = bytepluscc_vpc_vpc.main.vpc_id
}

output "subnet_ids" {
  value = [
    bytepluscc_vpc_subnet.subnet_1a.subnet_id,
    bytepluscc_vpc_subnet.subnet_1b.subnet_id,
  ]
}

output "nat_gateway_id" {
  value = bytepluscc_natgateway_ngw.main.nat_gateway_id
}

output "nat_eip" {
  value = bytepluscc_vpc_eip.nat.eip_address
}

output "key_pair_name" {
  value = bytepluscc_ecs_keypair.main.key_pair_name
}

output "cluster_id" {
  value = bytepluscc_vke_cluster.main.cluster_id
}

output "node_pool_id" {
  value = bytepluscc_vke_node_pool.main.node_pool_id
}

output "kubeconfig_note" {
  value = "No bytepluscc kubeconfig resource is exposed in provider v0.0.27, so retrieve kubeconfig from the BytePlus console or another supported CLI/API flow after cluster creation."
}
