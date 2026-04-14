resource "bytepluscc_vke_cluster" "main" {
  project_name              = var.project_name
  name                      = "${var.name_prefix}-cluster"
  description               = "TF VKE cluster via bytepluscc"
  delete_protection_enabled = false

  cluster_config = {
    subnet_ids = [
      bytepluscc_vpc_subnet.subnet_1a.subnet_id,
      bytepluscc_vpc_subnet.subnet_1b.subnet_id,
    ]
    api_server_public_access_enabled = true
    api_server_public_access_config = {
      public_access_network_config = {
        billing_type = 3
        bandwidth    = var.api_server_bandwidth
        isp          = "BGP"
      }
    }
    resource_public_access_default_enabled = true
  }

  pods_config = {
    pod_network_mode = "VpcCniShared"
    vpc_cni_config = {
      subnet_ids = [
        bytepluscc_vpc_subnet.subnet_1a.subnet_id,
        bytepluscc_vpc_subnet.subnet_1b.subnet_id,
      ]
      trunk_eni_enabled = false
    }
  }

  services_config = {
    service_cidrsv_4 = [var.service_cidr_v4]
  }

  kubernetes_version_create = var.kubernetes_version
  tags                      = local.common_tags

  depends_on = [bytepluscc_natgateway_snatentry.vpc_egress]
}

resource "bytepluscc_vke_node_pool" "main" {
  cluster_id = bytepluscc_vke_cluster.main.cluster_id
  name       = "${var.name_prefix}-main-node-pool"

  auto_scaling = {
    enabled          = true
    min_replicas     = var.node_min_replicas
    max_replicas     = var.node_max_replicas
    desired_replicas = var.node_desired_replicas
    subnet_policy    = "ZoneBalance"
  }

  node_config = merge(
    {
      instance_type_ids = [var.node_instance_type]
      subnet_ids = [
        bytepluscc_vpc_subnet.subnet_1a.subnet_id,
        bytepluscc_vpc_subnet.subnet_1b.subnet_id,
      ]
      system_volume = {
        type = var.node_system_volume_type
        size = var.node_system_volume_size
      }
      security = merge(
        {
          login = {
            ssh_key_pair_name = bytepluscc_ecs_keypair.main.key_pair_name
          }
        },
        length(var.node_security_group_ids) > 0 ? {
          security_group_ids = var.node_security_group_ids
        } : {}
      )
      instance_charge_type  = "PostPaid"
      name_prefix           = "${var.name_prefix}-vke-node"
      project_name          = var.project_name
      public_access_enabled = false
      tags                  = local.common_tags
    },
    var.node_image_id != null ? {
      image_id = var.node_image_id
    } : {}
  )

  kubernetes_config = {
    labels = [
      {
        key   = "node_pool"
        value = "main"
      }
    ]
    cordon = false
  }

  tags = local.common_tags
}

resource "bytepluscc_vke_addon" "csi_ebs" {
  cluster_id = bytepluscc_vke_cluster.main.cluster_id
  name       = "csi-ebs"

  depends_on = [bytepluscc_vke_node_pool.main]
}

resource "bytepluscc_vke_addon" "csi_nas" {
  cluster_id = bytepluscc_vke_cluster.main.cluster_id
  name       = "csi-nas"

  depends_on = [bytepluscc_vke_node_pool.main]
}