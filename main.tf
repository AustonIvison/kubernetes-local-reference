resource "null_resource" "kind_cluster" {
  triggers = {
    cluster_name = var.cluster_name
    node_image   = var.node_image
    config_path  = var.kubeconfig_path
    worker_count = var.worker_node_count
  }

  provisioner "local-exec" {
    command = <<EOT
      cat <<CONFIG > kind-config.yaml
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
nodes:
- role: control-plane
  extraPortMappings:
  - containerPort: 30000
    hostPort: 8080
    listenAddress: "0.0.0.0"
    protocol: TCP
%{ for i in range(var.worker_node_count) }
- role: worker
%{ endfor }
CONFIG
      kind create cluster --name ${self.triggers.cluster_name} --image ${self.triggers.node_image} --kubeconfig ${self.triggers.config_path} --config kind-config.yaml
      rm kind-config.yaml
    EOT
  }

  provisioner "local-exec" {
    when    = destroy
    command = <<EOT
      kind delete cluster --name ${self.triggers.cluster_name}
      rm -f ${self.triggers.config_path}
    EOT
  }
}
