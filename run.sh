#!/usr/bin/env bash
set -euo pipefail # incase any command fails silently it will stop the script from continuing

cd "$(dirname "$0")" # run from the root of the directory

# destroy the terrafrom thing
if [ "${1:-}" = "destroy" ]; then
  terraform -chdir=infra destroy -auto-approve
  exit 0
fi


if command -v ansible-playbook >/dev/null 2>&1; then
  :   # if ansible is already available on PATH instead of using source and activating an env which we may not be sure if they have on their system
elif [ -f "$HOME/netops-venv/bin/activate" ]; then # try to activate it via the env
  set +u; source "$HOME/netops-venv/bin/activate"; set -u
else # otherwise tell the user that they need the env
  echo "ERROR: ansible-playbook not found and ~/netops-venv does not exist" >&2
  exit 1
fi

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
