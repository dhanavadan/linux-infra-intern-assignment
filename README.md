# Linux Infrastructure Hardening & Provisioning Automation Lab

This infrastructure repository automates the package state lifecycle, system hardening policies, background log maintenance timers, and health validation suites within an isolated local Linux virtual instance.

## Architecture Overview
* **Target OS**: Ubuntu Server 22.04.5 LTS
* **Deployment Scope**: Local VirtualBox Virtual Machine Environment (No Cloud Integrations)
* **Application Payload**: Micro Python-based HTTP web engine tracking configured variable parameters
* **Automation Driver**: Idempotent POSIX Bash script automation suite

## One-Command Deployment Setup Instruction
To instantly configure, deploy, and harden the system baseline, execute the following entry command inside the repository directory:
```bash
sudo ./scripts/provision.sh
'''
## AI Assistance Notes
During this assignment, AI was utilized as a virtual assistant to help troubleshoot Git authentication blocks, explain specific Linux path errors, and assist with formatting markdown documentation[cite: 1]. Every command, script, and systemd configuration was manually executed, verified, and tested by me directly inside the local Virtual Machine environment to ensure full functional compliance and system stability[cite: 1].

## Demo Video
[Click here to watch the submission demo video](https://drive.google.com/file/d/1NRemdYKFzV8cM4uzr3eP-aQRcaAfiFiR/view?usp=sharing)
