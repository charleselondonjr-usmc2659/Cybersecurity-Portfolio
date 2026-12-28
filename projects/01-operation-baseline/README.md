# Operation Baseline — RHEL Service and Network Security Assessment

**Evidence status:** Prior documented personal lab observations. Service remediation was verified in the lab; formal control compliance and raw evidence verification are outside the scope of this portfolio.

## Objective

Investigate the network exposure of a personally controlled RHEL 9 VM, identify unnecessary functionality for a simulated application-server role, make a controlled change, and confirm the outcome after reboot.

## Environment

- Isolated VMware host-only network
- RHEL server and Windows assessment workstation
- systemd, ss, firewalld, Nmap, PowerShell, RPM and DNF

The application-server mission and lack of printing requirement were simulated. No approved enterprise baseline or real mission system was involved.

~~~mermaid
flowchart LR
    W[Windows assessment workstation] -->|Host-only virtual network| R[RHEL lab server]
    R --> S[Local services and socket inventory]
    R --> F[Firewall and routing review]
~~~

## Procedure and selected commands

1. Correct the virtual-network placement and verify host connectivity and SSH reachability.
2. Review listening sockets, running services, and active firewall zones.
3. Investigate CUPS and relevant service activation units. Compare with the simulated role.
4. Disable unnecessary printing functionality in the isolated environment.
5. Verify the local socket and unit states after reboot; cross-check selected TCP ports from the assessment workstation.
6. Inventory installed packages and preview dependency changes without approving actual package removal.

~~~bash
ip -4 -br addr
sudo ss -tulpen
systemctl --type=service --state=running
sudo firewall-cmd --get-active-zones
sudo firewall-cmd --list-all

sudo ss -ltnp '( sport = :631 )'
systemctl status cups.service cups.socket cups.path
# Only after confirming printing is unnecessary and the change is authorized:
sudo systemctl disable --now cups.service cups.socket cups.path
systemctl is-active cups.service cups.socket cups.path
sudo ss -ltnp '( sport = :631 )'

rpm -qa | grep -i cups
sudo dnf remove cups --assumeno
ip route
~~~

~~~powershell
# Substitute the address of your own authorized lab VM.
$LabVm = '192.0.2.10'
Test-NetConnection -ComputerName $LabVm -Port 22
Test-NetConnection -ComputerName $LabVm -Port 631
nmap -sT -sV -p 22,80,443,631,9090 $LabVm
~~~

The address is a documentation placeholder, not the original lab address. Record previous unit states before changing them; restore the approved prior state if required. Disabling a unit does not block every future activation mechanism, and it does not uninstall packages.

## Observed evidence (sanitized summary, not fabricated terminal output)

| Check | Recorded observation | Interpretation |
|---|---|---|
| CUPS before change | Active; IPv4 loopback TCP/631 listener | Locally available; no demonstrated direct remote exposure |
| CUPS after reboot | Checked units inactive; local TCP/631 listener absent | Listener-removal objective met in the lab |
| Remote TCP/22 | Open | SSH was reachable; authentication and patch compliance not assessed |
| Remote TCP/631 | Filtered | Scanner could not determine whether the port was open or closed |
| Remote TCP/80 and 443 | Filtered | No definitive service state from this scan |
| Remote TCP/9090 | Closed | No accepting service observed despite a firewall allowance |
| Package inventory | 10 CUPS-related packages; simulated DNF removal proposed 18 packages | Dependency review needed; removal deferred |
| Update connectivity | Subscription client network error; enabled repos; no default route on host-only network | Update access not verified; specific missing patches not established |

## Security assessment

**CM-7 — Least Functionality:** Unneeded printing functionality was identified for the simulated role. The lab remediation addressed the listener and checked activation units. A filtered port is not evidence of an exploitable vulnerability.

**CM-3 / CM-4 — Change control and impact analysis:** A preview showed wider package dependencies. Maintain the disabled configuration until the approved baseline and dependencies can be reviewed; avoid indiscriminate package removal.

**SI-2 — Flaw Remediation:** The isolated network blocked normal external update connectivity. This is a validation limitation, not a proven missing-patch finding. Use an authorized update mechanism before judging patch status.

## Lessons learned

- Separate installed software, active services, listening ports, firewall rules and actual reachability.
- Recheck changes after reboot rather than assuming persistence.
- When evidence is incomplete, state what is unknown and recommend a next step.

## References

- [NIST SP 800-53 Rev. 5](https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final)
- [Red Hat RHEL 9 — Managing systemd](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/html/configuring_basic_system_settings/managing-systemd_configuring-basic-system-settings)
- [Nmap — Port scanning basics](https://nmap.org/book/man-port-scanning-basics.html)
