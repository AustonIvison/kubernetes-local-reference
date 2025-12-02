variable "cluster_name" {
  description = "The name of the Kind cluster"
  type        = string
  default     = "local-k8s"
}

variable "node_image" {
  description = "The Docker image for the Kind nodes (determines K8s version)"
  type        = string
  default     = "kindest/node:v1.34.0"
}

variable "worker_node_count" {
  description = "Number of worker nodes to provision"
  type        = number
  default     = 3
}

variable "kubeconfig_path" {
  description = "Path to the generated kubeconfig file"
  type        = string
  default     = "./kubeconfig"
}
