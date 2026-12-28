# VLAN and ACL Validation

**Status:** Original illustrative lab design based on networking study; device execution and results pending. No coursework answer files or actual configuration are included.

## Objective

Separate admin and service traffic with VLANs and apply a narrow routed IPv4 ACL. Allow one designated admin host to access an isolated SSH server while blocking other admin-to-service traffic.

~~~mermaid
flowchart LR
    A[Admin A .10] --- S[Switch]
    B[Admin B .20] --- S
    S --- C[SSH server .10]
    S ---|802.1Q trunk| R[Router and ACL]
~~~

| VLAN | Isolated lab subnet | Gateway |
|---|---|---|
| 10 Admin | 10.10.10.0/24 | 10.10.10.1 |
| 20 Services | 10.10.20.0/24 | 10.10.20.1 |

Admin hosts use 10.10.10.10 and .20; server uses 10.10.20.10. Use these only in an isolated nonoverlapping lab. Configure a reachable test SSH server; interface identifiers vary by image.

## 1. Configure the switch

~~~text
configure terminal
vlan 10
 name ADMIN
vlan 20
 name SERVICES
interface range FastEthernet0/1 - 2
 switchport mode access
 switchport access vlan 10
interface FastEthernet0/3
 switchport mode access
 switchport access vlan 20
interface GigabitEthernet0/1
 switchport mode trunk
 switchport trunk allowed vlan 10,20
end
show vlan brief
show interfaces trunk
~~~

If supported and required by the platform, specify dot1q trunk encapsulation before trunk mode.

## 2. Configure inter-VLAN routing

~~~text
configure terminal
interface GigabitEthernet0/0
 no ip address
 no shutdown
interface GigabitEthernet0/0.10
 encapsulation dot1Q 10
 ip address 10.10.10.1 255.255.255.0
interface GigabitEthernet0/0.20
 encapsulation dot1Q 20
 ip address 10.10.20.1 255.255.255.0
end
show ip interface brief
show ip route
~~~

Confirm host gateway and cross-VLAN SSH reachability before filtering. If the baseline fails, fix addressing, trunk, routes or service state first.

## 3. Configure and apply the complete ACL

~~~text
configure terminal
ip access-list extended ADMIN-TO-SERVICES
 10 permit tcp host 10.10.10.10 host 10.10.20.10 eq 22
 20 deny ip 10.10.10.0 0.0.0.255 10.10.20.0 0.0.0.255 log
 30 permit ip 10.10.10.0 0.0.0.255 any
exit
interface GigabitEthernet0/0.10
 ip access-group ADMIN-TO-SERVICES in
end
show ip access-lists ADMIN-TO-SERVICES
show ip interface GigabitEthernet0/0.10
~~~

The first matching entry determines action. The final permit deliberately permits other traffic from the admin subnet, followed by implicit deny. This example filters ingress from the admin VLAN only; it does not secure same-VLAN traffic, IPv6, or flows initiated from the service network.

## 4. Validation plan

| Test | Expected | Observed |
|---|---|---|
| Admin A to SSH server TCP/22 | Allowed | Pending |
| Admin B to SSH server TCP/22 | Denied | Pending |
| Admin A to server ICMP | Denied | Pending |
| Both admin hosts to gateway | Reachable if ICMP enabled | Pending |

Check ACL counter changes and client results in the same time window. A timeout alone does not prove ACL enforcement. If authorized rollback is necessary, remove the binding with `no ip access-group ADMIN-TO-SERVICES in` on the subinterface and restore the previous configuration; do not use rollback to expose production traffic.

## Reference

- [Cisco IOS XE — Configuring and applying IP ACLs](https://www.cisco.com/c/en/us/td/docs/routers/asr920/configuration/guide/sec-data-acl/17-1-1/b-sec-data-acl-xe-17-1-asr920/b-sec-data-acl-xe-17-1-asr920_chapter_01.html)
