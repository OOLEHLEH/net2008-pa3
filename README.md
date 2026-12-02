# NET2008 PA3 - DevOps Log Report Pipeline

Processes web access logs using Docker and publishes JSON/XML reports through Nginx.
Terraform creates the Docker network, volume and containers; Ansible configures Nginx.

# Requirements
- Docker Desktop with Ubuntu WSL2 integration
- Terraform, Ansible, Python 3, curl
- community.docker collection and Python Docker SDK

# Usage
- Put the log file in `data/access.log`.
- Run `./run.sh` and open http://localhost:8800.
- Run `./run.sh destroy` to remove infrastructure.
