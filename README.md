# net2008-pa3
Turns an access log file written by a web server into a summary and publishes it on a webpage for easy access, with one command to run the entire thing. 

## Requirements
Platform: Linux, macOS and Windows WSL 2
Tools: Ansible with `community.docker` installed, Terraform, Docker, Python 3
(if Ansible isn't in your PATH it will try to activate `~/netops-venv` )
## Usage
Place the access.log in the data directory and run:
`./run.sh`
Then head on over to http://localhost:8800 to see the report.

To clean up:
`./run.sh destroy`
