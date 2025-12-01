resource "null_resource" "kind_cluster" {
  triggers = {
    cluster_name = var.cluster_name
    node_image   = var.node_image
    config_path  = var.kubeconfig_path
  }

  provisioner "local-exec" {
    command = <<EOT
      kind create cluster --name ${self.triggers.cluster_name} --image ${self.triggers.node_image} --kubeconfig ${self.triggers.config_path}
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
