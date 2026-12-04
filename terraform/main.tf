terraform {
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.0"
    }
  }
}

provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
  }
}

resource "helm_release" "smart_dashboard" {
  name       = "smart-dashboard"
  chart      = "../helm/smart-dashboard"
}