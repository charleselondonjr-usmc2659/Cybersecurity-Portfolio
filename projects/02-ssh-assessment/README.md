# SSH Configuration Assessment

**Status:** Follow-on lab procedure; host tests and observed results pending.

## Objective

Compare on-disk configuration, effective OpenSSH settings and actual behavior against an example approved lab policy. Use a non-root test account and working authorized public key. The sample target policy prohibits root SSH access and password and keyboard-interactive authentication.

## Steps

1. Confirm service state, listener and installed package.
2. Inspect the main configuration and included files. Validate syntax and effective settings, including connection-specific Match rules.
3. Check the approved key login from an isolated authorized client.
4. Review offered authentication methods without sending a password, correlate logs, and propose corrections only if policy and behavior differ.

~~~bash
rpm -q openssh-server
sudo systemctl status sshd --no-pager
sudo ss -lntp
sudo ls -la /etc/ssh/sshd_config.d/
sudo sshd -t
sudo sshd -T | grep -E '^(permitrootlogin|passwordauthentication|kbdinteractiveauthentication|pubkeyauthentication|authenticationmethods) '
sudo sshd -T -C user=labuser,host=client.example,addr=192.0.2.20,laddr=192.0.2.10,lport=22 | grep -E '^(permitrootlogin|passwordauthentication|kbdinteractiveauthentication|pubkeyauthentication|authenticationmethods) '
~~~

Substitute actual test context and review any nondefault daemon arguments or config paths. Verify trusted host key before connecting, retain a recovery console and use an authorized key.

~~~bash
ssh -o BatchMode=yes -o IdentitiesOnly=yes -i ~/.ssh/lab_key labuser@192.0.2.10
ssh -v -o PubkeyAuthentication=no -o KbdInteractiveAuthentication=no -o PreferredAuthentications=password -o NumberOfPasswordPrompts=0 labuser@192.0.2.10
sudo journalctl --utc -u sshd --since "15 minutes ago" --no-pager
~~~

Run the journal query on the server. A rejected connection is not sufficient proof that password authentication is disabled; compare offered methods, effective policy and server evidence. The second command does not submit a password. Do not collect secrets or real log extracts for publication.

## Validation plan

| Check | Expected | Actual |
|---|---|---|
| Effective root access | Disabled | Pending |
| Password and keyboard-interactive | Disabled | Pending |
| Approved key access | Successful | Pending |
| Events | Correlate with test account/time | Pending |

If a change is needed, confirm an alternate authorized recovery path, capture previous settings, get approval, check syntax before reloading and retest both approved and prohibited methods. AC-17 and IA-2 may be relevant, depending on the approved baseline; these checks do not establish full compliance.

## References

- [OpenSSH sshd manual](https://man.openbsd.org/sshd)
- [Red Hat RHEL 9 — Securing networks](https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/9/html/securing_networks/)
