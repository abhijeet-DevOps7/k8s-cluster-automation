# Variables for Kubernetes Cluster Automation - AWS EKS
# Author: Abhijeet DevOps

################################################################################
# General Configuration
################################################################################

variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-west-2"
  
  validation {
    condition = can(regex("^[a-z]+-[a-z]+-[0-9]$", var.aws_region))
    error_message = "AWS region must be in format like 'us-west-2'."
  }
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
  
  validation {
    condition = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "k8s-automation"
  
  validation {
    condition = can(regex("^[a-z][a-z0-9-]*[a-z0-9]$", var.project_name))
    error_message = "Project name must start with a letter, contain only lowercase letters, numbers, and hyphens."
  }
}

################################################################################
# VPC Configuration
################################################################################

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
  
  validation {
    condition = can(cidrhost(var.vpc_cidr, 0))
    error_message = "VPC CIDR must be a valid IPv4 CIDR block."
  }
}

variable "single_nat_gateway" {
  description = "Should be true to provision a single shared NAT Gateway across all of your private networks"
  type        = bool
  default     = false
}

variable "allowed_cidr_blocks" {
  description = "List of CIDR blocks allowed to access cluster API server"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

################################################################################
# EKS Cluster Configuration
################################################################################

variable "cluster_version" {
  description = "Kubernetes version to use for the EKS cluster"
  type        = string
  default     = "1.28"
  
  validation {
    condition = can(regex("^1\\.[0-9]+$", var.cluster_version))
    error_message = "Cluster version must be in format '1.XX'."
  }
}

variable "cluster_endpoint_public_access" {
  description = "Indicates whether or not the Amazon EKS public API server endpoint is enabled"
  type        = bool
  default     = true
}

################################################################################
# EKS Node Group Configuration - System
################################################################################

variable "node_instance_types" {
  description = "List of instance types associated with the EKS Node Group for system nodes"
  type        = list(string)
  default     = ["t3.medium", "t3.large"]
}

variable "node_capacity_type" {
  description = "Type of capacity associated with the EKS Node Group. Valid values: ON_DEMAND, SPOT"
  type        = string
  default     = "ON_DEMAND"
  
  validation {
    condition = contains(["ON_DEMAND", "SPOT"], var.node_capacity_type)
    error_message = "Node capacity type must be either ON_DEMAND or SPOT."
  }
}

variable "node_disk_size" {
  description = "Disk size in GiB for worker nodes"
  type        = number
  default     = 50
  
  validation {
    condition = var.node_disk_size >= 20 && var.node_disk_size <= 1000
    error_message = "Node disk size must be between 20 and 1000 GiB."
  }
}

variable "node_min_size" {
  description = "Minimum number of system nodes"
  type        = number
  default     = 1
  
  validation {
    condition = var.node_min_size >= 0
    error_message = "Node minimum size must be 0 or greater."
  }
}

variable "node_max_size" {
  description = "Maximum number of system nodes"
  type        = number
  default     = 10
  
  validation {
    condition = var.node_max_size >= 1
    error_message = "Node maximum size must be 1 or greater."
  }
}

variable "node_desired_size" {
  description = "Desired number of system nodes"
  type        = number
  default     = 2
  
  validation {
    condition = var.node_desired_size >= 1
    error_message = "Node desired size must be 1 or greater."
  }
}

################################################################################
# EKS Node Group Configuration - Application
################################################################################

variable "app_node_instance_types" {
  description = "List of instance types associated with the EKS Node Group for application nodes"
  type        = list(string)
  default     = ["m5.large", "m5.xlarge", "m5a.large", "m5a.xlarge"]
}

variable "app_node_min_size" {
  description = "Minimum number of application nodes"
  type        = number
  default     = 0
  
  validation {
    condition = var.app_node_min_size >= 0
    error_message = "Application node minimum size must be 0 or greater."
  }
}

variable "app_node_max_size" {
  description = "Maximum number of application nodes"
  type        = number
  default     = 20
  
  validation {
    condition = var.app_node_max_size >= 1
    error_message = "Application node maximum size must be 1 or greater."
  }
}

variable "app_node_desired_size" {
  description = "Desired number of application nodes"
  type        = number
  default     = 3
  
  validation {
    condition = var.app_node_desired_size >= 0
    error_message = "Application node desired size must be 0 or greater."
  }
}

################################################################################
# EKS Addon Versions
################################################################################

variable "ebs_csi_driver_version" {
  description = "Version of the EBS CSI driver addon"
  type        = string
  default     = "v1.24.1-eksbuild.1"
}

variable "coredns_version" {
  description = "Version of the CoreDNS addon"
  type        = string
  default     = "v1.10.1-eksbuild.5"
}

variable "kube_proxy_version" {
  description = "Version of the Kube Proxy addon"
  type        = string
  default     = "v1.28.2-eksbuild.2"
}

variable "vpc_cni_version" {
  description = "Version of the VPC CNI addon"
  type        = string
  default     = "v1.15.1-eksbuild.1"
}

################################################################################
# Helm Chart Versions
################################################################################

variable "aws_load_balancer_controller_version" {
  description = "Version of the AWS Load Balancer Controller Helm chart"
  type        = string
  default     = "1.6.2"
}

variable "cluster_autoscaler_version" {
  description = "Version of the Cluster Autoscaler Helm chart"
  type        = string
  default     = "9.29.1"
}

variable "metrics_server_version" {
  description = "Version of the Metrics Server Helm chart"
  type        = string
  default     = "3.11.0"
}

variable "cert_manager_version" {
  description = "Version of the Cert Manager Helm chart"
  type        = string
  default     = "v1.13.2"
}

variable "external_dns_version" {
  description = "Version of the External DNS Helm chart"
  type        = string
  default     = "6.28.6"
}

################################################################################
# Monitoring and Logging
################################################################################

variable "enable_monitoring_stack" {
  description = "Whether to deploy Prometheus, Grafana, and related monitoring tools"
  type        = bool
  default     = true
}

variable "prometheus_version" {
  description = "Version of the Prometheus Helm chart"
  type        = string
  default     = "25.1.0"
}

variable "grafana_version" {
  description = "Version of the Grafana Helm chart"
  type        = string
  default     = "6.60.4"
}

variable "fluentd_version" {
  description = "Version of the Fluentd Helm chart"
  type        = string
  default     = "0.4.0"
}

################################################################################
# Security Configuration
################################################################################

variable "enable_irsa" {
  description = "Whether to create IAM role for service accounts"
  type        = bool
  default     = true
}

variable "enable_kms_encryption" {
  description = "Whether to enable KMS encryption for EKS secrets"
  type        = bool
  default     = true
}

variable "enable_pod_security_policy" {
  description = "Whether to enable Pod Security Policy"
  type        = bool
  default     = false
}

variable "enable_network_policy" {
  description = "Whether to enable Network Policy support"
  type        = bool
  default     = true
}

################################################################################
# GitOps Configuration
################################################################################

variable "enable_argocd" {
  description = "Whether to deploy ArgoCD for GitOps"
  type        = bool
  default     = true
}

variable "argocd_version" {
  description = "Version of the ArgoCD Helm chart"
  type        = string
  default     = "5.46.8"
}

variable "argocd_server_additional_config" {
  description = "Additional configuration for ArgoCD server"
  type        = map(any)
  default     = {}
}

################################################################################
# Backup Configuration
################################################################################

variable "enable_velero" {
  description = "Whether to deploy Velero for backup and restore"
  type        = bool
  default     = false
}

variable "velero_version" {
  description = "Version of the Velero Helm chart"
  type        = string
  default     = "5.1.4"
}

variable "backup_retention_days" {
  description = "Number of days to retain backups"
  type        = number
  default     = 30
  
  validation {
    condition = var.backup_retention_days > 0
    error_message = "Backup retention days must be greater than 0."
  }
}

################################################################################
# Cost Optimization
################################################################################

variable "enable_karpenter" {
  description = "Whether to deploy Karpenter for advanced node management"
  type        = bool
  default     = false
}

variable "karpenter_version" {
  description = "Version of the Karpenter Helm chart"
  type        = string
  default     = "v0.32.1"
}

variable "spot_instance_pools" {
  description = "Number of Spot instance pools across which to allocate your Spot capacity"
  type        = number
  default     = 2
  
  validation {
    condition = var.spot_instance_pools >= 1 && var.spot_instance_pools <= 20
    error_message = "Spot instance pools must be between 1 and 20."
  }
}

################################################################################
# Scaling Configuration
################################################################################

variable "cluster_proportional_autoscaler_enabled" {
  description = "Whether to enable cluster proportional autoscaler for DNS"
  type        = bool
  default     = true
}

variable "vertical_pod_autoscaler_enabled" {
  description = "Whether to enable Vertical Pod Autoscaler"
  type        = bool
  default     = false
}

variable "horizontal_pod_autoscaler_enabled" {
  description = "Whether to enable Horizontal Pod Autoscaler"
  type        = bool
  default     = true
}

################################################################################
# Domain and SSL Configuration
################################################################################

variable "domain_name" {
  description = "Domain name for ingress resources"
  type        = string
  default     = ""
}

variable "certificate_arn" {
  description = "ARN of the SSL certificate for ALB"
  type        = string
  default     = ""
}

variable "hosted_zone_id" {
  description = "Route53 hosted zone ID for DNS records"
  type        = string
  default     = ""
}

################################################################################
# Additional Configuration
################################################################################

variable "map_roles" {
  description = "Additional IAM roles to add to the aws-auth configmap"
  type = list(object({
    rolearn  = string
    username = string
    groups   = list(string)
  }))
  default = []
}

variable "map_users" {
  description = "Additional IAM users to add to the aws-auth configmap"
  type = list(object({
    userarn  = string
    username = string
    groups   = list(string)
  }))
  default = []
}

variable "tags" {
  description = "Additional tags to apply to all resources"
  type        = map(string)
  default     = {}
}