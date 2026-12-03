# Screenshot checklist

Save each picture in the `screenshots` folder with the name shown.

**Before uploading, check that the picture shows no passwords, email addresses, phone numbers, faces, or anything from an employer.**

## Week 1: server
- [x] [`01-nat-network.png`](screenshots/01-nat-network.png): VirtualBox network page with 10.10.10.0/24 and DHCP off
- [x] [`02-dc01-settings.png`](screenshots/02-dc01-settings.png): DC01 summary with memory, disk and NAT Network
- [x] [`03-server-desktop.png`](screenshots/03-server-desktop.png): first login, with Server Manager open
- [x] [`04-name-and-ip.png`](screenshots/04-name-and-ip.png): Command Prompt after `hostname` and `ipconfig /all`
- [x] [`05-active-directory.png`](screenshots/05-active-directory.png): Active Directory Users and Computers showing hotel.internal
- [x] [`06-dns-test.png`](screenshots/06-dns-test.png): `nslookup dc01.hotel.internal` with the right address
- [x] [`07-dhcp-scope.png`](screenshots/07-dhcp-scope.png): DHCP window with the address range

## Week 2: users and PC
- [x] [`08-departments.png`](screenshots/08-departments.png): the department folders (OUs)
- [x] [`09-csv-import.png`](screenshots/09-csv-import.png): PowerShell after the bulk import finishes
- [x] [`10-users-created.png`](screenshots/10-users-created.png): the new accounts in Active Directory
- [x] [`11-pc-gets-ip.png`](screenshots/11-pc-gets-ip.png): `ipconfig /all` on FD-PC01 with an address from DC01
- [x] [`12-domain-joined.png`](screenshots/12-domain-joined.png): FD-PC01 system page showing hotel.internal
- [x] [`13-staff-login.png`](screenshots/13-staff-login.png): `whoami` on FD-PC01 as a front desk user

## Week 3: files, printing and rules
- [x] [`14-folder-permissions.png`](screenshots/14-folder-permissions.png): who can open the Accounting folder
- [x] [`14b-all-folder-permissions.png`](screenshots/14b-all-folder-permissions.png): `icacls` showing who can open all six folders
- [x] [`15-access-denied.png`](screenshots/15-access-denied.png): a front desk user blocked from the Accounting folder
- [x] [`16-print-server.png`](screenshots/16-print-server.png): the shared front desk printer
- [x] [`16b-test-print.png`](screenshots/16b-test-print.png): a test print from FD-PC01, sent by Maria Reyes
- [x] [`17-group-policy.png`](screenshots/17-group-policy.png): the list of policies and where each one is linked
- [x] [`17b-shared-drive.png`](screenshots/17b-shared-drive.png): the `S:` drive that Group Policy added on FD-PC01
- [x] [`17c-printer-policy.png`](screenshots/17c-printer-policy.png): the front desk printer that Group Policy added for Maria Reyes
- [x] [`17d-lockout-policy.png`](screenshots/17d-lockout-policy.png): the rule that locks an account after 5 wrong passwords
- [x] [`17e-password-rules.png`](screenshots/17e-password-rules.png): `net accounts` on DC01 showing the password and lockout rules
- [x] [`17f-usb-blocked.png`](screenshots/17f-usb-blocked.png): the policy that blocks USB drives on hotel PCs
- [x] [`17g-pc-security.png`](screenshots/17g-pc-security.png): the 10-minute screen lock and USB blocking in one policy
- [x] [`18-policy-applied.png`](screenshots/18-policy-applied.png): `gpresult /r` on FD-PC01, showing the policies Maria Reyes gets
- [x] [`18b-pc-policy-applied.png`](screenshots/18b-pc-policy-applied.png): the policies FD-PC01 itself gets
- [x] [`19-file-restored.png`](screenshots/19-file-restored.png): a deleted file brought back
- [x] [`19b-backup-done.png`](screenshots/19b-backup-done.png): the finished backup of the shared folders
- [x] [`19c-file-deleted.png`](screenshots/19c-file-deleted.png): the empty folder before the file was brought back

## Week 4: tickets
- [ ] `20-ticket-board.png`: the ticket list in Jira Service Management
- [ ] Two pictures per ticket: `T01-before.png` (the problem) and `T01-after.png` (fixed)

## Week 5: remote management
- [ ] `21-remote-tool.png`: both machines in the remote management tool
- [ ] `22-remote-update.png`: an update installed remotely

## Any time: camera
- [ ] `23-camera-live.png`: the live camera, with no people in view
- [ ] `24-motion-recording.png`: a saved motion recording
