# Ansible K3s Cluster Deployment

This repository contains Ansible playbooks for deploying a lightweight Kubernetes cluster using K3s on Ubuntu servers.

## Features

- Automated K3s installation on master and worker nodes
- Secure SSH key-based authentication
- Configurable cluster settings
- Idempotent operations

## Prerequisites

- Ansible 2.10 or later
- Ubuntu 20.04+ target servers
- SSH access to all nodes with private key

## Quick Start

1. Update inventory file with your server IPs:
   ```bash
   vi inventory/hosts
   ```

2. Configure SSH private key path in `ansible.cfg`

3. Run the deployment:
   ```bash
   ./scripts/deploy.sh
   ```
   Or:
   ```bash
   make deploy
   ```

4. Verify the cluster:
   ```bash
   ansible -i inventory/hosts master -m shell -a "KUBECONFIG=/etc/rancher/k3s/k3s.yaml kubectl get nodes"
   ```

## Project Structure

├── ansible.cfg
├── inventory/
├── playbooks/
├── roles/k3s/
├── scripts/
├── .gitignore
├── README.md
├── CHANGELOG.md
├── LICENSE
└── Makefile
