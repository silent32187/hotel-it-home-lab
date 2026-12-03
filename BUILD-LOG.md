# Build log

## 3 December 2026

**Done**
- Lowered DC01 from 4 GB to 2 GB of memory, so the host PC can run DC01 and FD-PC01 together.
- Prepared a list of 22 made-up staff and a PowerShell script that creates their accounts.
- Created six department folders (OUs) in Active Directory: Front Desk, Housekeeping, F&B, Accounting, HR and IT.
- Created the department groups, and made three staff accounts by hand: Maria Reyes, Jose Cruz and Ana Garcia. Checked under Member Of that Maria is in Front Desk Staff.
- Put the staff list and script on a small virtual CD, because DC01 has no shared folder or clipboard with the host PC.
- Ran the script on DC01. It created 22 accounts with no problems and added each one to its department group. With the three made by hand, the hotel has 25 staff accounts.
- Checked in Active Directory that the Front Desk and HR accounts are in the right departments.
- Shut DC01 down and took the restore point "Accounts done".
- Created the FD-PC01 virtual machine for Windows 11: 2 CPUs, 4 GB memory, 64 GB disk that grows as needed, EFI, TPM 2.0 and Secure Boot, connected to the NAT network.
- Installed Windows 11 Enterprise Evaluation on FD-PC01 with a local account, `localadmin`.
- Tested DHCP: the PC got 10.10.10.100 from DC01 (10.10.10.10), with the right gateway, DNS server and domain name.
- Renamed the PC to FD-PC01 and joined it to the `hotel.internal` domain.
- Logged in to FD-PC01 as Maria Reyes, a front desk user, with the domain account. `whoami` shows `hotel\maria.reyes`.
- Shut both machines down and took the restore point "Week 2 done" on DC01 and FD-PC01.
- Made a folder for each of the six departments in `C:\Shares` on DC01 and shared `Shares` on the network.
- Turned off inherited permissions on each department folder, removed the general Users group, and gave only that department's group the Modify permission.
- Checked all six folders with `icacls C:\Shares\*`. Each one lists its own department group, and none lists the Users group.
- Opened `\\DC01\Shares` from FD-PC01 as Maria Reyes, a front desk user. Windows blocked the Accounting folder with "You do not have permission".
- Saved a text file in the Front Desk folder as Maria, to check that staff can use their own department folder.
- Installed the Print Server role on DC01 and shared a made-up printer, Front Desk Printer, as `FrontDeskPrinter`. It uses the `NUL:` port, so jobs finish without a real printer.
- Connected to the printer from FD-PC01 as Maria and printed a page from Notepad. The print queue showed the job as Printed, with `maria.reyes` as the owner.
- Made the Group Policy "Hotel - Shared Drive", which gives every user the `Shares` folder as an `S:` drive. Ran `gpupdate /force` on FD-PC01, and Hotel Shares (S:) showed up for Maria.
- Made the Group Policy "Hotel - Front Desk Printer" on the Front Desk OU, so only front desk staff get the printer. Removed the printer I had added by hand, updated the policies on FD-PC01, and the printer came back for Maria.
- Set the account lockout rule in the Default Domain Policy: 5 wrong passwords lock the account for 30 minutes, and the count resets after 30 minutes.
- Set the minimum password length to 12 in the same policy, then checked on DC01 with `net accounts` that both rules are active.
- Made a Hotel PCs OU and moved FD-PC01 into it, so rules for staff PCs do not apply to the server.
- Made the Group Policy "Hotel - PC Security" on the Hotel PCs OU. It locks the screen after 10 minutes without use, and blocks reading from and writing to USB drives.
- Restarted FD-PC01 and ran `gpresult /r` as Maria. It lists "Hotel - Front Desk Printer" and "Hotel - Shared Drive" as applied.
- Ran `gpresult /r /scope computer` as an administrator on FD-PC01. It lists "Hotel - PC Security" and "Default Domain Policy" as applied. USB blocking has not been tested with a real USB drive yet.
- Installed Windows Server Backup on DC01, added a second 20 GB virtual disk, and formatted it as `Backup (B:)`.
- Backed up `C:\Shares` to `B:`. The backup finished with the status Completed.
- Tested the backup: deleted a file from the Front Desk folder without using the Recycle Bin, then brought it back with Recover in Windows Server Backup. The file returned to the same folder.

**Problem: PowerShell did not recognize the script name**
- **What I saw:** `New-HotelStaff.ps1` gave "The term 'New-HotelStaff.ps1' is not recognized", although the file was in the folder.
- **Cause:** PowerShell does not run scripts from the current folder by name alone.
- **Fix:** typed `.\New-HotelStaff.ps1`. The `.\` means "in this folder".

**Problem: FD-PC01 failed to boot the first time**
- **What I saw:** VirtualBox said "The VM failed to boot", and the screen showed "No bootable option or device was found".
- **Cause:** "Press any key to boot from CD or DVD" only waits a few seconds. No key was pressed in time, and the new disk was still empty, so there was nothing to start from.
- **Fix:** kept the Windows 11 ISO in the drive, clicked Mount and Retry Boot, and a key was pressed at the message. Windows 11 Setup opened.
- **Screenshot:** [no bootable device](screenshots/problem-05-no-boot-device.png)

**Problem: staff could add folders beside the department folders**
- **What I saw:** while testing as Maria, I could make a new folder at the top of `\\DC01\Shares`. Staff should save only inside their own department folder.
- **Cause:** only the six department folders were locked. `C:\Shares` itself still had the permissions it got from the `C:` drive, which let every user make new folders.
- **Fix:** deleted the test folder. On DC01, turned off inheritance on `C:\Shares` with `icacls`, removed the old permissions of the Users group, and gave it only Read and Execute.
- **Check:** tried again as Maria. Windows said "You need permission to perform this action".
- **Lesson:** test as a normal user, and check the parent folder too, not only the folders inside it.
- **Screenshots:** [before the fix](screenshots/problem-06-staff-could-add-folders.png), [after the fix](screenshots/problem-06-fixed.png)

## 2 December 2026

**Done**
- Downloaded the Windows Server 2022 evaluation ISO from Microsoft.
- Created a VirtualBox NAT network, `10.10.10.0/24`, with DHCP turned off because DC01 will provide it.
- Created the DC01 virtual machine: 2 CPUs, 4 GB memory, 60 GB disk that grows as needed.
- Connected DC01 to the NAT network instead of plain NAT, so other virtual machines can reach it.
- Installed Windows Server 2022 Standard Evaluation (Desktop Experience) and logged in as Administrator.
- Named the server DC01 and gave it a fixed address: 10.10.10.10, mask 255.255.255.0, gateway 10.10.10.1. DNS was 8.8.8.8 until DC01 ran its own DNS.
- Set the time zone to UTC+08:00.
- Installed Active Directory Domain Services and promoted DC01 to the first domain controller of a new forest, `hotel.internal`.
- Tested DNS on DC01: `dc01.hotel.internal` answers 10.10.10.10, and google.com resolves too.
- Installed DHCP on DC01 and created the Hotel Lan range, 10.10.10.100 to 10.10.10.200. Not tested with a PC yet.
- Checked the DHCP options: router 10.10.10.1, DNS server 10.10.10.10, domain name hotel.internal.
- Shut DC01 down and took the restore point "Week 1 done".
- Turned off unneeded startup apps on the host PC to free memory for the virtual machines.
- Downloaded the Windows 11 Enterprise evaluation ISO from Microsoft.

**Problem: VirtualBox would not accept the new disk name**
- **What I saw:** the disk location box was outlined in red when I created DC01 again.
- **Cause:** I had removed the first DC01 from the VirtualBox list, but its files stayed on the drive, so the name was already used.
- **Fix:** checked that the old disk was empty (2 MB), deleted the leftover DC01 folder, and created the virtual machine again.
- **Lesson:** when removing a virtual machine for good, choose "Delete all files".

**Problem: the Windows Server installer started again after the restart**
- **What I saw:** after the first part of the install, DC01 restarted and showed the installer from the beginning. The drive page listed Partition 2 with about 9 GB already used.
- **Cause:** DC01 started from the installer ISO again instead of its own drive.
- **Fix:** left the partitions alone, removed the ISO from the virtual drive, and restarted DC01 from its own drive. Setup continued to the Administrator password page.
- **Lesson:** do not press a key at "Press any key to boot from CD" after the first restart, and do not delete the partition that already has Windows on it.
- **Screenshot:** [installer showing the used partition](screenshots/problem-02-installer-started-again.png)

**Problem: VirtualBox crashed while taking a restore point**
- **What I saw:** DC01 froze at "Taking Online Snapshot". VirtualBox showed "Failed to open session", and the keyboard stayed captured by the frozen window.
- **What was checked:** the DC01 log and the Windows application event log. The VirtualBox background service (`VBoxSVC.exe`) had crashed about 20 seconds after the snapshot started.
- **Cause:** the service crashed while the running server's memory was being saved. No restore point was recorded.
- **Fix:** force-closed the frozen virtual machine, copied all of its files to a backup folder, took the restore point again while DC01 was off, then started it to confirm that Windows still loads.
- **Lesson:** shut the server down before taking a restore point, and back up the files before trying a repair.
