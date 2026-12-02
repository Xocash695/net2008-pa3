#!/usr/bin/env bash
set -euo pipefail # incase any command fails silently it will stop the script from continuing

cd "$(dirname "$0")" # run from the root of the directory

# destroy the terrafrom thing
if [ "${1:-}" = "destroy" ]; then
  terraform -chdir=infra destroy -auto-approve
  exit 0
fi


source ~/netops-venv/bin/activate # activate the python virtual env with ansible
# build the docker image
docker build -t net2008-pa3:1.0 app/

# telling terraform to run from the infra directory
terraform -chdir=infra init

terraform -chdir=infra apply -auto-approve -no-color | tee evidence/terraform_apply.txt


STUDENT_ID="$(terraform -chdir=infra output -raw student_id_last4)" # get the student id


REPORT_URL="$(terraform -chdir=infra output -raw report_url)" # get the url that it publishs to

ansible-playbook -i ansible/inventory.ini ansible/site.yml -e student_id_last4="$STUDENT_ID" # report the student id

ANSIBLE_NOCOLOR=1 ansible-playbook -i ansible/inventory.ini ansible/site.yml -e student_id_last4="$STUDENT_ID" | tee evidence/ansible_run2.txt # write to the evidence

python3 tools/check_report.py "$REPORT_URL" | tee evidence/check_report.txt # export the check against the report check

curl -fsS "$REPORT_URL/summary.json" > evidence/summary.json # save the summary
