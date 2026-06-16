# Security Hardening Checklist

This document tracks the security baseline configurations applied to the local mini lab environment and outlines intentional exclusions for administrative transparency.

## Applied Security Hardening Controls

### 1. Principle of Least Privilege (Operational User Isolation)
* **Control**: Created a dedicated, non-root system user account named `infra_ops` to execute the web service payload.
* **Reasoning**: Restricting the service to a non-privileged operational shell prevents an attacker from gaining immediate root compromise across the OS file subsystem if the application layer is ever penetrated.
* **Implementation**: Enforced `/bin/false` shell assignment to block manual interactive console logins.

### 2. Network Shielding & Edge Hardening
* **Control**: Enabled the Uncomplicated Firewall (UFW) with a strict default incoming drop policy.
* **Reasoning**: Restricts exposed service entry vectors exclusively to predefined deployment requirements.
* **Implementation**: Configured explicit permit tracking rules for incoming SSH traffic on port 22 and the web endpoint application on port 8080/tcp.

### 3. Discretionary Access Controls (File Subsystem Security)
* **Control**: Locked directory paths under `/opt/infra-demo` and `/var/log/infra-demo`.
* **Reasoning**: Restricts unauthorized data discovery or malicious runtime parameter injection from other unprivileged users residing on the host environment.
* **Implementation**: Modified recursive folder group and owner metadata to `infra_ops` and stripped global read/write flags via strict `750` mode adjustments.

---

## Intentionally Skipped Hardening Controls

### 1. Multi-Factor Authentication (MFA) and SSH Key Enforcement
* **Status**: **Skipped**.
* **Reasoning**: This assignment environment is fully isolated inside a localized network sandbox utilizing internal VirtualBox host-only and NAT networking interfaces. Enforcing static cryptographic keys during this initial staging layer introduces unnecessary configuration overhead for local VM reprovisioning flows.
* **Mitigation**: Production deployments will be configured to strip out standard password authentication entirely in favor of managed hardware tokens.
