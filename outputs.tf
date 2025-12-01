output "cluster_name" {
  description = "The name of the created cluster"
  value       = var.cluster_name
}

output "kubeconfig_path" {
  description = "The path to the kubeconfig file"
  value       = var.kubeconfig_path
}

output "cluster_endpoint" {
  description = "The endpoint for the Kubernetes API"
  value       = "Check 'kubectl cluster-info' for the endpoint"
}
