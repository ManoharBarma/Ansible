# Ansible K3s Cluster Deployment

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Ansible](https://img.shields.io/badge/Ansible-2.10+-blue.svg)](https://ansible.com/)
[![K3s](https://img.shields.io/badge/K3s-v1.24+-green.svg)](https://k3s.io/)

This repository contains Ansible playbooks and roles for deploying a lightweight Kubernetes cluster using K3s on Ubuntu servers.

## Features

- Automated K3s installation on master and worker nodes
- Secure SSH key-based authentication
- Configurable cluster settings via variables
- Idempotent operations for safe re-runs

## Prerequisites

- Ansible 2.10 or later
- Ubuntu 20.04+ target servers
- SSH access to all nodes with private key authentication
- Open firewall ports (6443 for API server, etc.)

## Quick Start

1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd ansible-k3s-deployment
   ```

2. Update inventory file with your server IPs:
   ```bash
   vi inventory/hosts
   ```

3. Configure SSH private key path in `ansible.cfg`:
   ```ini
   private_key_file = /path/to/your/private/key
   ```

4. Run the deployment script:
   ```bash
   ./scripts/deploy.sh
   ```
   Or use Make:
   ```bash
   make deploy
   ```
   Or manually:
   ```bash
   ansible-playbook playbooks/install_k3s.yml
   ```

5. Verify the cluster:
   ```bash
   ansible -i inventory/hosts master -m shell -a "KUBECONFIG=/etc/rancher/k3s/k3s.yaml kubectl get nodes"
   ```

## Project Structure

```
.
├── ansible.cfg              # Ansible configuration
├── inventory/               # Inventory files
│   └── hosts               # Host definitions
├── group_vars/             # Group variables
├── playbooks/              # Ansible playbooks
│   └── install_k3s.yml     # Main deployment playbook
└── roles/                  # Ansible roles
    └── k3s/                # K3s installation role
        ├── defaults/       # Default variables
        ├── handlers/       # Service handlers
        ├── meta/           # Role metadata
        └── tasks/          # Role tasks
```

## Configuration

### Variables

Key variables can be customized in `roles/k3s/defaults/main.yml`:

- `k3s_version`: K3s version to install (default: latest)
- `k3s_server_port`: API server port (default: 6443)
- `k3s_token_path`: Path to cluster token file

### Inventory

Define your hosts in `inventory/hosts`:

```ini
[master]
master.example.com

[workers]
worker1.example.com
worker2.example.com
```

## Security Notes

- Ensure SSH private keys are properly secured
- Configure firewall rules to restrict access to necessary ports only
- Use Ansible Vault for sensitive variables if needed

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

MIT License - see LICENSE file for details