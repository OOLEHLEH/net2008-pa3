#!/usr/bin/env bash
set -euo pipefail

# Move to the project root
cd "$(dirname "$0")"

# Handle destroy mode
if [[ "${1:-}" == "destroy" ]]; then
    terraform -chdir=infra destroy -auto-approve
    exit 0
fi

# Stage 1: Build the Docker image
echo "Building Docker image..."
docker build -t net2008-pa3:1.0 ./app

echo "Docker image built successfully."

# Stage 2: Create infrastructure with Terraform
echo "Applying Terraform infrastructure..."
terraform -chdir=infra init
terraform -chdir=infra apply -auto-approve | tee evidence/terraform_apply.txt

echo "Terraform infrastructure created successfully."

# Stage 3: Configure the report container with Ansible
echo "Reading Terraform outputs..."
report_url=$(terraform -chdir=infra output -raw report_url)
student_id_last4=$(terraform -chdir=infra output -raw student_id_last4)

echo "Running Ansible (first run)..."
ansible-playbook -i ansible/inventory.ini ansible/site.yml \
    --extra-vars "student_id_last4=$student_id_last4"

echo "Running Ansible (second run)..."
ansible-playbook -i ansible/inventory.ini ansible/site.yml \
    --extra-vars "student_id_last4=$student_id_last4" \
    | tee evidence/ansible_run2.txt

echo "Ansible configuration completed."

# Stage 4: Validate the report
echo "Checking report..."
python3 tools/check_report.py "$report_url" | tee evidence/check_report.txt

# Save the JSON summary as evidence
curl -fsS "$report_url/summary.json" -o evidence/summary.json

echo "Pipeline completed successfully."
