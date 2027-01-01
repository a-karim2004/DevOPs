terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "docker-desktop"
}

variable "namespace_name" {
  type    = string
  default = "monitoring"
}

resource "kubernetes_namespace" "monitoring" {
  metadata {
    name = var.namespace_name
  }
}
