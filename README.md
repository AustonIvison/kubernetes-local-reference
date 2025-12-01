# Local Kubernetes Cluster Reference (Terraform)

This repository serves as a reference for deploying local Kubernetes clusters using Terraform and [Kind](https://kind.sigs.k8s.io/) (Kubernetes IN Docker).

## Prerequisites

*   [Docker](https://www.docker.com/)
*   [Terraform](https://www.terraform.io/)
*   [Kind](https://kind.sigs.k8s.io/) (Optional, but useful for debugging)
*   [kubectl](https://kubernetes.io/docs/tasks/tools/)

## Usage

1.  Initialize Terraform:
    ```bash
    terraform init
    ```

2.  Plan the deployment:
    ```bash
    terraform plan
    ```

3.  Apply the configuration:
    ```bash
    terraform apply
    ```

4.  Configure kubectl:
    The kubeconfig will be generated automatically in the root directory. You can use it with:
    ```bash
    export KUBECONFIG=${PWD}/kubeconfig
    kubectl get nodes
    ```

## Structure

*   `main.tf`: Main Terraform configuration.
*   `versions.tf`: Provider versions and constraints.
*   `variables.tf`: Input variables.
*   `outputs.tf`: Output values.
