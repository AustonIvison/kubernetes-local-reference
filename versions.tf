terraform {
  required_version = ">= 1.0.0"

  required_providers {
    kind = {
      source  = "tehcy/kind"
      version = ">= 0.0.16"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.0.0"
    }
  }
}

provider "kind" {}

provider "kubernetes" {
  config_path = pathexpand(var.kubeconfig_path)
}
