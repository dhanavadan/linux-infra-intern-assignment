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
