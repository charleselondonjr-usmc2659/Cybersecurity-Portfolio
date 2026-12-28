# Security Assessment and Risk Communication

**Status:** Reporting sample adapted from the documented personal Operation Baseline lab. No formal authorization or production assessment is represented.

## Briefing

During an assessment of a simulated RHEL application server, I identified CUPS printing functionality with no documented need for the simulated role. The local IPv4 loopback listener did not establish remote exposure, but unnecessary functionality can increase attack surface. I mapped the condition to the intent of CM-7, disabled the relevant units, and verified that the listener was absent after reboot. A separate remote scan reported port 631 as filtered; that does not prove a vulnerable service exists. I recommend reviewing the approved software baseline, dependency impact and update mechanism before determining final compliance.

## Formal recommendation

**Subject:** Personal RHEL lab — unnecessary printing functionality and remaining validation

**Observed condition:** CUPS listened on IPv4 loopback before remediation. The checked service, socket and path units remained inactive after reboot; the local listener was absent.

**Applicable requirement:** CM-7 (Least Functionality) supports restricting system functionality to justified needs. In this case the mission role was simulated, not an approved operational baseline.

**Risk and mission impact:** Unneeded code or activation paths may increase exposure, but no specific exploitable weakness, remote access or compromise was established. Removing packages without dependency analysis may disrupt needed functionality.

**Recommended action:** Maintain the disabled-service state; compare installed packages with the approved baseline, review the simulated removal transaction and dependencies, then obtain approval before package changes. Provide an authorized update method appropriate to the lab's network isolation.

**Validation:** Repeat local service/socket checks after reboot; verify approved application and remote management functionality; confirm update availability through an authorized path; gather actual patch evidence before making a remediation finding.

**Residual risk:** Remaining package presence, possible alternate activation paths, approved baseline, application dependencies and patch state are open questions.

**Decision required:** In a real operational environment, the system owner and appropriate risk authority would review the evidence, approve changes or evaluate an exception. The lab makes no such decision.

## Evidence discipline

| Method | Lab record | Limitation |
|---|---|---|
| Examine | Service state, listeners, firewall and package inventory | Sanitized narrative, no raw captured artifacts in portfolio |
| Test | Remote scan and post-reboot listener validation | Limited to recorded lab checks |
| Interview | No interview conducted | Role and requirements simulated |

## References

- [Operation Baseline](../01-operation-baseline/README.md)
- [NIST SP 800-53A Rev. 5](https://csrc.nist.gov/pubs/sp/800/53/a/r5/final)
