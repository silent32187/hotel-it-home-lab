# Hotel IT Home Lab (simulated)

A small Windows network for a made-up hotel, built in VirtualBox to practice IT support work: user accounts, networking, file access, printers, backups and support tickets.

This is a personal learning project. The hotel and its staff are not real.

**Status:** in progress, started December 2026

## Network

| Device | Role | Address |
|---|---|---|
| Gateway | VirtualBox NAT network | 10.10.10.1 |
| DC01 | Windows Server 2022: Active Directory, DNS, DHCP, files, printing | 10.10.10.10 |
| FD-PC01 | Windows 11 front desk PC | From DHCP |

Network: `10.10.10.0/24`. Domain: `hotel.internal`.

The table shows the planned design. The list below shows what is finished.

## Progress

- [x] NAT network created, with VirtualBox DHCP turned off
- [x] Windows Server 2022 installed on DC01
- [x] Server name and fixed IP address
- [x] Active Directory domain `hotel.internal`
- [x] DNS tested
- [x] DHCP installed, with the range 10.10.10.100 to 10.10.10.200
- [x] DHCP tested with FD-PC01
- [x] Departments, groups and staff accounts
- [x] Accounts created in bulk from a CSV with PowerShell
- [x] FD-PC01 joined to the domain, and a front desk user logged in
- [x] Department folders with permissions
- [x] Print server
- [x] Group Policy: drives, printers, screen lock, USB blocking
- [x] Backup and restore
- [ ] Support tickets: break, find the cause, fix, document
- [ ] Remote monitoring and updates
- [ ] IP camera and recording software

## Where to look

- [Build log](BUILD-LOG.md): what I did, and the problems I fixed along the way
- [Screenshots](SCREENSHOTS.md): proof of each step
- [Tickets](tickets/): practice support tickets with cause and fix
- [Scripts](scripts/): PowerShell used in the lab
