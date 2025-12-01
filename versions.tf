terraform {
  required_version = ">= 1.0.0"

  required_providers {
    kind = {
      source  = "kyma-incubator/kind"
      version = ">= 0.0.11"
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
