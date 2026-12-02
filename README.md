# net2008-pa3
Turns an access log file written by a web server into a summary and publishes it on a webpage for easy access, with one command to run the entire thing. 

## Requirements
- Platform: Linux, macOS and Windows WSL 2
- Tools: Ansible with `community.docker` installed, Terraform, Docker, Python 3
- If Ansible isn't in your PATH it will try to activate `~/netops-venv`
## Usage
### To run
Place the access.log in the data directory and run:
`./run.sh` from the root of the project  directory.
Then head on over to http://localhost:8800 to see the report.
### To clean up:
Run `./run.sh destroy` from the root of the project directory.
