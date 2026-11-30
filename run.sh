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
