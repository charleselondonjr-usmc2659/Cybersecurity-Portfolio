# Cybersecurity Portfolio

**Charles E. London Jr. | Cybersecurity and Information Systems Security**

Selected work from personal labs and professional development. This portfolio emphasizes technical evidence, defensible security findings, controlled remediation, and communication of residual risk.

## Featured project: Operation Baseline

[**RHEL Service and Network Security Assessment**](projects/01-operation-baseline/README.md)

In a personal isolated Linux lab, I investigated active services and network exposure, found unnecessary printing functionality for a simulated server role, disabled the relevant units, and verified removal of the local listener after reboot. I documented remaining dependency and update-connectivity questions rather than claiming full compliance.

## Selected projects

| Project | Skills | Evidence status |
|---|---|---|
| [Operation Baseline](projects/01-operation-baseline/README.md) | RHEL, systemd, firewalld, Nmap, CM-7 | Prior recorded lab observations; service remediation verified in the lab |
| [SSH Configuration Assessment](projects/02-ssh-assessment/README.md) | SSH policy, effective settings, access validation | Procedure; host tests pending |
| [VLAN and ACL Validation](projects/03-network-segmentation/README.md) | Cisco IOS, inter-VLAN routing, access control | New illustrative lab design; device tests pending |
| [Authentication Log Triage](projects/04-authentication-log-triage/README.md) | Bash, log analysis, repeatable test cases | Synthetic-data exercise; fixture tests passed |
| [Security Assessment and Risk Communication](projects/05-risk-communication/README.md) | NIST controls, technical writing, validation, risk | Reporting sample adapted from Operation Baseline |

## My assessment approach

Scope and requirements → Evidence → Test → Risk → Recommendation → Validation.

I distinguish observed results from expectations, configurations from runtime behavior, and a potential weakness from an established vulnerability. A lab result is not a determination of compliance or authorization for an operational system.

## Scope and data handling

All examples are from personal educational environments or explicitly synthetic scenarios. No raw operational data, employer records, credentials, or nonpublic organizational material is included. Only run commands against systems you are authorized to assess. Platform syntax and approval requirements vary.
