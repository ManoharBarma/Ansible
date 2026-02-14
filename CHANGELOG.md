# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial Ansible project structure for K3s cluster deployment
- K3s role with configurable defaults, handlers, and metadata
- Support for multi-node K3s clusters with master and worker nodes
- Comprehensive README with setup and usage instructions
- MIT License for open-source distribution
- Contributing guidelines and code of conduct
- GitHub issue and pull request templates
- Pre-commit hooks for code quality
- Makefile for common development tasks
- Ansible collections requirements

### Changed
- Enhanced K3s role to use variables for better configurability

### Fixed
- Improved idempotency for K3s installation tasks