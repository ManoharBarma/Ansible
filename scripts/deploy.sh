#!/bin/bash

# K3s Cluster Deployment Script
# This script automates the deployment of a K3s cluster using Ansible

set -e

echo "Starting K3s cluster deployment..."

# Check if ansible is installed
if ! command -v ansible-playbook &> /dev/null; then
    echo "Ansible is not installed. Please install Ansible first."
    exit 1
fi

# Check if inventory file exists
if [ ! -f "inventory/hosts" ]; then
    echo "Inventory file inventory/hosts not found. Please create it."
    exit 1
fi

# Run the playbook
ansible-playbook playbooks/install_k3s.yml

echo "K3s cluster deployment completed successfully!"
echo "You can verify the cluster with:"
echo "ansible -i inventory/hosts master -m shell -a 'KUBECONFIG=/etc/rancher/k3s/k3s.yaml kubectl get nodes'"
