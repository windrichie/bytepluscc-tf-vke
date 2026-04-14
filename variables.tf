variable "region" {
  description = "BytePlus region for all resources."
  type        = string
  default     = "ap-southeast-3"
}

variable "project_name" {
  description = "BytePlus project name."
  type        = string
  default     = "default"
}

variable "name_prefix" {
  description = "Prefix used for resource names."
  type        = string
  default     = "tf-test"
}

variable "vpc_cidr" {
  description = "VPC CIDR block."
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_1a_cidr" {
  description = "CIDR block for the first subnet."
  type        = string
  default     = "10.0.0.0/24"
}

variable "subnet_1b_cidr" {
  description = "CIDR block for the second subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "zone_1a" {
  description = "Zone for the first subnet."
  type        = string
  default     = "ap-southeast-3a"
}

variable "zone_1b" {
  description = "Zone for the second subnet."
  type        = string
  default     = "ap-southeast-3b"
}

variable "nat_gateway_spec" {
  description = "Specification for the NAT gateway."
  type        = string
  default     = "Small"
}

variable "nat_eip_bandwidth" {
  description = "Bandwidth in Mbps for the NAT EIP."
  type        = number
  default     = 10
}

variable "service_cidr_v4" {
  description = "Service CIDR used by the VKE cluster."
  type        = string
  default     = "192.168.0.0/24"
}

variable "kubernetes_version" {
  description = "Kubernetes version to request for the VKE cluster."
  type        = string
  default     = "1.30"
}

variable "api_server_bandwidth" {
  description = "Public API server bandwidth in Mbps."
  type        = number
  default     = 100
}

variable "node_instance_type" {
  description = "Worker node instance type."
  type        = string
  default     = "ecs.g3i.large"
}

variable "node_image_id" {
  description = "Optional explicit image ID for VKE nodes. Leave null to let BytePlus choose the default image."
  type        = string
  default     = null
}

variable "node_system_volume_type" {
  description = "System volume type for worker nodes."
  type        = string
  default     = "ESSD_PL0"
}

variable "node_system_volume_size" {
  description = "System volume size in GiB for worker nodes."
  type        = number
  default     = 40
}

variable "node_min_replicas" {
  description = "Minimum worker count for the node pool."
  type        = number
  default     = 2
}

variable "node_max_replicas" {
  description = "Maximum worker count for the node pool."
  type        = number
  default     = 5
}

variable "node_desired_replicas" {
  description = "Desired worker count for the node pool."
  type        = number
  default     = 2
}

variable "node_security_group_ids" {
  description = "Optional security groups for worker node ENIs."
  type        = list(string)
  default     = []
}
