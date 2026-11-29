# DevOps Automation Project

## Project Description

Automated Linux server configuration using Ansible.

## Technologies

- Ubuntu 26.04 LTS
- Ansible
- SSH
- Nginx
- Git
- GitHub Actions 

## Features

- Package cache update
- Automatic user creation
- Nginx installation
- Web server configuration
- HTML website deployment
- Idenpotency verification
- CI validation

## Run the project

ansible-playbook -i inventory.ini playbook.yml -K

## Results

First run: ok=6, changed=4, failed=0
Second run: ok=6, changed=0, failed=0
