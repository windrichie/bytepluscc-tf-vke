locals {
  common_tags = [
    {
      key   = "project"
      value = var.project_name
    },
    {
      key   = "managed-by"
      value = "terraform"
    },
  ]
}

resource "bytepluscc_ecs_keypair" "main" {
  key_pair_name = "${var.name_prefix}-kpair"
  project_name  = var.project_name
  description   = "SSH key pair for ${var.name_prefix} VKE nodes"
  tags          = local.common_tags
}
