# NET2008 PA3 - DevOps Log Report Pipeline

Automates web log analysis using Docker, Terraform and Ansible.
Builds a Docker image to process access logs and generates JSON/XML reports.
Terraform creates Docker networking, storage and containers.
Ansible installs and configures Nginx to serve the reports.

# Requirements
- Docker Desktop with Ubuntu WSL integration
- Terraform, Ansible, Python 3 and curl
- Ansible community.docker collection and Python Docker SDK

# Usage
- Place the log file at `data/access.log`.
- Run the pipeline: `./run.sh`
- Open http://localhost:8800
- Destroy infrastructure: `./run.sh destroy`
