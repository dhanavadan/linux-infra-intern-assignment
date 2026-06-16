# Local VM Reprovisioning Flow Guide

This operational manual documents how to execute snapshot isolation workflows to verify pristine image redeployments within a localized testing environment.

## Execution Workflow

1.  **Baseline Image Staging**: Install a fresh copy of Ubuntu Server 22.04 LTS within VirtualBox.
2.  **Snapshot Capture**: Prior to executing automation layers, gracefully power down the machine and generate a cold local state capture snapshot named `PRISTINE_BASE`.
3.  **Environment Automation Execution**: Boot the VM machine layer, clone down the primary master repository branch, and execute the automated environment setup workflow:
```bash
    sudo ./scripts/provision.sh
    ```
4.  **Baseline Destruction Validation**: Intentionally modify application files, terminate background tracking, or alter critical folder settings to test script stability.
5.  **State Reset Execution**: To roll back modifications or execute clean validation cycles, restore the machine layer back to your baseline capture point.
