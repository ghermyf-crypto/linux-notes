# ROUND 1 DEBIAN PASSWORD

pparker (you)  
	password: Fr13ndlyN31ghb0r\!  
tstark  
	password: 1AmIr0nM4n\!  
ppotts  
	password: RunTh3C0mp4ny\!  
hhogan  
	password: security1  
nfury  
	password: D1r3ct0r0fSH13LD  
mhill  
	password: D3putyD1r3ct0r\!  
pcoulson  
	password: V1nt4g3Tr4d1ngC4rds  
bbanner  
swilson  
sstrange  
slang  
cdanvers  
okoye  
kbishop  
ybelova  
jfoster  
nleeds  
mjwatson  
jtorres  
pcarter

# **Linux Checklist**

# 1\. ReadMe

# 2\. Forensics

# 3\. Run update in background

# 4\. Unauthorized users/User Auditing

# 5\. Configure passwords

# 6\. Prohibited software

Hacking Tools

- [ ] WireShark  
- [ ] Nmap/Zenmap  
- [ ] Angry IP Scanner  
- [ ] Sam Spade  
- [ ] Metasploit Framework  
- [ ] Nikto  
- [ ] Aircrack-ng  
- [ ] Netcad  
- [ ] Ophcrack  
- [ ] John the Ripper  
- [ ] THC-Hydra  
- [ ] Hashcat

Games, Entertainment, etc.

- [ ] Aisleriot (Solitaire)  
- [ ] Mahjongg  
- [ ] Mines  
- [ ] Sudoku  
- [ ] Zangband

Adware Banned Unless Crit Service

- [ ] Nectar Toolbar  
- [ ] FileZilla Server  
- [ ] Apache  
- [ ] Nginx  
- [ ] Telnet  
- [ ] RIP Listener  
- [ ] WireShark

# 7\. SSH and critical services

8\. Configure apache and web services

# 9\. Secure services like LightDM by disabling guest login

How to Secure Light DM:

```
sudo vi /etc/lightdm/lightdm.conf.d/50-no-guest.conf
in this file disallow enter edit mode and make allow-guest=false 
```

# 10\. Disable adm/root login

# 11\. Firewall

# 12\. Media files that are prohibited

13\. Check for backdoors

- [ ] Tini.exe  
- [ ] JavaScript Backdoors  
- [ ] Netcad  
- [ ] DarkComet RAT  
- [ ] VNC

14\. BitTorrent Clients

- [ ] Transmission  
- [ ] Deluge  
- [ ] qBitTorrent  
- [ ] uTorrent  
- [ ] BitTorrent  
- [ ] Vuze  
- [ ] KTorrent  
- [ ] FrostWire  
- [ ] aMule

15\. Check bashrc (Profile) in home directory  
16\. Enable the auditd  
sudo systemctl enable auditd  
sudo systemctl start auditd  
17\. Do not require CTRL+ALT+DEL \[disabled\]  
18\. Configure automatic updates   
sudo dpkg-reconfigure \-plow unattended-upgrades\\  
APT::Periodic::Update-Package-Lists "1";  
APT::Periodic::Unattended-Upgrade "1";  
19.review for any vlun

/ finds the origin or going down a level  
.. is the parent dictionary is one folder up  
Ls.. lists the file in the parent directory  
Black box testing is when ur testing and you don’t know anything  
White box testing is where you know everything  
Grey box testing is where you know the volabilities 

index html is how you reference the /path\>:path/   
.

./server is how you start a server	or ./name  
The curl \-v command enables verbose mode, providing detailed information about the entire process of making an HTTP request and receiving a response. 

To talk to the system when you need to encode . / in a different format  
Base 64 is data represented in letters and numbers

Control character is a character that does something  
Python3 puts this into a state where it can read python and linux  
exit() exit python

Ls \-l  /ect  lists it in long form  
Pwd is where you are in the file system  
Home is where the users directory is kept  
The color can give hints to what type of a file   
If there is a d in front of a persimmon set that is a dictionary  
Ls \-l list all the folder more indepth  
Cd lets us go inside the file  
Cd \-  is the control z of getting into a folder  
Control L is clear  
Mkdir is how to make command  
Rmdir \[file name\] removes a file  
Rm \-rf is delete folder  
Cat shows the text  
Ls \-a list all the contents of a folder even if hidden  
Touch .\[file name\] to make a hidden film \-rf / dealates everything(root file)

**7/15/25**  
Pointer points to a certain spot in the memory.  
 A buffer is an area created on the stack  
We know the size of the buffer when is being compiled   
You have to set the size of the buffer when the stack is being compiled

Types of memory

Heep \= dynamic and headache   
Stack \= you can see anything on the stack by moving the pointer to the  place in the stack and then it shows/runs the thing the pointer pointed to.

Stack is a special part of ram where you assign value from the bottom up and stop at the top if x=\[value\]; the stack allocates a section for the value.

Pc stand for program counter

Return \[x+y\] means to return to from where you came  
In a list you put the values one by one if you run out of buffer it overrights code this is call buffer overflow 

Buffer overflow has not been solved since 1994

ACE means arbitrary code execution \= using your computer to run my software by reprogramming the stack using buffer over flow

A char is a one bite value

Stack frame is all of the memory and all of the values in the memory

16 values per hexadecimal character

LE is smallest to biggest  
BE is working  biggest to smallest

Something are stored in LE that are not stored in BE and the other way around

The stacks are drawn mostly upside down  
For a intel device the pointer is stored using LE  
LE is used in intel   
Because stack location are long we say just the last 4 values

0a means it’s the end of the line

Text- real only  
data   
Heep extends down  
  \|  
  \|  
           v   
Stack  
Kernal

To make a file executable use \$ chmod \+x name   
To talk use ./name (what ever you want)  
Use \-h and \-help to get more info from a program

To use grep put the world then the file grep "world" example.txt

Basic search in a file: Search for a specific word in a file named example.txt.  
bash  
grep "world" example.txt

Ignore case: Search for "world", "World", "WORLD", etc., using the \-i option.  
bash  
grep \-i "world" example.txt

Show line numbers: Display the line number where each match is found using the \-n option.  
bash  
grep \-n "Hello" example.txt

Invert the match: Show all lines that do not contain the pattern using the \-v option.  
bash  
grep \-v "bubble" sort.c

Search whole words only: Match "World" but not "Worlds" or "HelloWorld" using the \-w option.  
bash  
grep \-w "World" example.txt

Recursive search: Search through all files in the current directory and its subdirectories using the \-r option.  
bash  
grep \-r "pattern" .

Count matches: Display only the count of matching lines using the \-c option.  
bash  
grep \-c "hello" example.txt

Display surrounding lines (context): Show lines before (-B), after (-A), or both (-C) the match.  
bash  
grep \-C 2 "Worlds" example.txt   
\# Displays the match and 2 lines before and after it.

Piping output: Use the output of one command as the input for grep. This is especially useful for filtering the output of system commands.  
bash  
ls \-l \| grep staff   
\# Filters the 'ls \-l' output to only show lines containing "staff".

Example for ssh:  
ssh username@remote\_host

Example for ssh with ports:  
Ssh  \-p “port\_number” username@remote\_host  
Ssh username@remote\_host:”port\_number”

Find system services:

which nmap zenmap apache2 nginx lighttpd wireshark tcpdump nc.traditional nikto ophcrack

Look for running services:  
systemctl list-units \--type=service \-- state=active 

Chage:  
 \-M maxim \-m minimum  \-W warning  
chage \-M 90 \-m 1 \-W 7

**/etc/passwd:** it has all the users in the system and it can show if it is a deamon/service or a user using the user id

**/etc/shadow:** it holds the passwd and is hashed and can tell you if a user passwd is locked 

**/etc/group:** shows the group info of all users and services

**/etc/login.defs:** has passwd auditing info and other

**/etc/pam.d:** the directory that has all of pam related stuff 

## 1\.[Ghermys Linux Scripts](https://drive.google.com/drive/u/0/folders/1qoyUOkkBG4Ge7mconpe-MMzylXHrLK28)

# **PAM** 

(you must install the libartys before configing)  
Sudo apt update  
Sudo apt install libpam-cracklib libpam-pwquality \-y

# **FAILLOCK**

# 

In /usr/share/pam-configs/faillock type the following text:   
Name: Lockout on failed logins   
Default: no  
 Priority: 0   
Auth-Type: Primary   
Auth: \[default=die\] 			pam\_faillock.so authfail

In /usr/share/pam-configs/faillock\_reset type the following text:   
Name: Reset lockout on success  
 Default: no   
Priority: 0   
Auth-Type: Additional  
 Auth: required 			pam\_faillock.so authsucc

In /usr/share/pam-configs/faillock\_notify type the following text:   
Name: Notify on account lockout Default: no   
Priority: 1024   
Auth-Type: Primary  
 Auth: requisite 			pam\_faillock.so preauth

# **Nulllock**

 Sudo nano /etc/login.defs   
And modify pam\_unix.so to have nulllock at the end of it  
ii1.)kernel.randomize\_va\_space=2  
2.)net.ipv4.tcp\_syncookies=1

				Source list for debian 13

deb http\://deb.debian.org/debian/ trixie main contrib non-free non-free-firmware  
deb-src http\://deb.debian.org/debian/ trixie main contrib non-free non-free-firmware  
   
deb http\://security.debian.org/debian-security trixie-security main contrib non-free non-free-firmware  
deb-src http\://security.debian.org/debian-security trixie-security main contrib non-free non-free-firmware

\# Trixie updates  
deb http\://deb.debian.org/debian/ trixie-updates main contrib non-free non-free-firmware  
deb-src http\://deb.debian.org/debian/ trixie-updates main contrib non-free non-free-firmware

				Source list from debian 22.04 

deb http\://archive.ubuntu.com/ubuntu jammy main restricted universe multiverse  
deb http\://archive.ubuntu.com/ubuntu jammy-updates main restricted universe multiverse  
deb http\://security.ubuntu.com/ubuntu jammy-security main restricted universe multiverse   

				Source list for mint 

deb http\://packages.linuxmint.com \<codename\> main upstream import backport \#id:linuxmint\_main

deb http\://archive.ubuntu.com/ubuntu \<ubuntu\_codename\> main restricted universe multiverse  
deb http\://archive.ubuntu.com/ubuntu \<ubuntu\_codename\>-updates main restricted universe multiverse  
deb http\://archive.ubuntu.com/ubuntu \<ubuntu\_codename\>-backports main restricted universe multiverse

deb http\://security.ubuntu.com/ubuntu/ \<ubuntu\_codename\>-security main restricted universe multiverse     
				Ubuntu 18.0.4 source list

deb http\://in.archive.ubuntu.com/ubuntu/ bionic main restricted universe multiverse  
deb http\://in.archive.ubuntu.com/ubuntu/ bionic-updates main restricted universe multiverse  
deb http\://in.archive.ubuntu.com/ubuntu/ bionic-backports main restricted universe multiverse  
deb http\://security.ubuntu.com/ubuntu bionic-security main restricted universe multiverse

deb-src http\://in.archive.ubuntu.com/ubuntu/ bionic main restricted universe multiverse  
deb-src http\://security.ubuntu.com/ubuntu bionic-security main restricted universe multiverse  
deb-src http\://in.archive.ubuntu.com/ubuntu/ bionic-backports main restricted universe multiverse  
deb-src http\://in.archive.ubuntu.com/ubuntu/ bionic-updates main restricted universe multiverse  
   

# Ssh keys

To add a ssh key u need to run it as the select user 

* Ssh-keygen \-t rsa

You need to enter a passphrase to make the key and then enter it to login   
The generated key should be located at  \~/.ssh

To enable automatic updates for linux mint you have to create a file called mintupdate-automatic-upgrades-enabled in the /var/lib/linuxmint directory. You must use sudo for this.  
Run:

* Sudo apt update&\&sudo apt install \\nmap \-y

Then get your ip address by running:

*  ip a show \| grep \-i "inet"

Or run:

* ip a show \| grep \-i "eth"

Then scan the pc from open ports:

* nmap \-sT “ur\_ip\_address\>”

Then run

* sudo nmap \-sU “ur\_IP\_address\>”

With these command run we have found all the open ports on our mechine  
Now check if you machine can talk to the internet for this do 

* Ping \-c 3 1.1.1.1.1

# Iptables

iptables works with a system of tables, chains, and rules.

* Tables: These are collections of chains for a specific purpose. The most commonly used table is filter, which is the default and is used for packet filtering.  
* Chains: These are lists of rules that are checked in order. For incoming traffic, the INPUT chain is used.  
* Rules: A rule specifies criteria for a packet (like its protocol or source address) and a target (what to do with the packet, e.g., ACCEPT or DROP).

Now this lists all active rules

*  sudo iptables \-L

To add rules to the fire wall run:  
sudo  iptables \-A INPUT \-p icmp \-j DROP

The command is constructed as follows:

* sudo iptables: The command to manage the firewall.  
* \-A INPUT: Append a rule to the INPUT chain.  
* \-p icmp: This rule applies to packets using the icmp protocol.  
* \-j DROP: If a packet matches, jump to the DROP target, which silently discards the packet without sending a response.

This command drops any icmp packers from all sources from being received  
Now run:

* Ping \-c 1.1.1.1

You shouldn’t receive anything from ping

Next to remove that rule do:  
Sudo iptables \-D  INPUT \-p icmp \-j DROP

# **CYBERPATRIOT — WINDOWS SERVER 2022**

## **Team Research & Learning Checklist**

**Purpose:** Prepare our team to understand, investigate, and secure a Windows Server 2022 machine during CyberPatriot competition.

**Team members:** \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Research start date:** \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Completion date:** \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

---

# **PART 1 — WINDOWS SERVER FUNDAMENTALS**

### **1\. Understanding Windows Server 2022**

* What is Windows Server 2022?  
* What is the difference between Windows 11 and Windows Server 2022?  
* What is a server?  
* What is a client computer?  
* What are server roles?  
* What are server features?  
* What is Server Manager?  
* What is the difference between a workgroup and a domain?  
* What is a domain controller?  
* What is the difference between local and domain accounts?  
* What are administrative privileges?  
* What is the difference between a standard user and an administrator?

### **2\. Important Windows Administration Tools**

Learn the purpose, location, and functionality of each tool.

* Computer Management (`compmgmt.msc`)  
* Local Users and Groups (`lusrmgr.msc`)  
* Local Security Policy (`secpol.msc`)  
* Group Policy Editor (`gpedit.msc`)  
* Group Policy Management (`gpmc.msc`)  
* Services (`services.msc`)  
* Registry Editor (`regedit`)  
* Task Manager  
* Event Viewer (`eventvwr.msc`)  
* Windows Firewall (`wf.msc`)  
* Task Scheduler (`taskschd.msc`)  
* Server Manager  
* Device Manager (`devmgmt.msc`)  
* Network Connections (`ncpa.cpl`)  
* Windows Defender

---

# **PART 2 — USER ACCOUNTS AND GROUPS**

### **3\. Local Users and Groups**

* What are local user accounts?  
* What are local groups?  
* What is the difference between users and groups?  
* How do you create a user?  
* How do you delete a user?  
* How do you disable and enable an account?  
* How do you reset an account's password?  
* How do you inspect account properties?  
* How do you identify unauthorized accounts?  
* How do you identify inactive or unnecessary accounts?  
* What is the built-in Administrator account?  
* What is the Guest account?  
* What is the purpose of account descriptions?

### **4\. Important Local Groups**

Research the purpose and privileges of each group.

* Administrators  
* Users  
* Guests  
* Remote Desktop Users  
* Backup Operators  
* Account Operators  
* Server Operators  
* Power Users  
* Remote Management Users  
* Event Log Readers

For each group, understand:

* What permissions does the group have?  
* What types of users should belong to it?  
* What security risks can unauthorized membership create?  
* How do you inspect group membership?

### **5\. Password and Account Security**

* What makes a strong password?  
* What is password complexity?  
* What is password history?  
* What is minimum password length?  
* What is maximum password age?  
* What is minimum password age?  
* What is an account lockout?  
* What is an account lockout threshold?  
* What is an account lockout duration?  
* What is the purpose of password policies?  
* How do you configure password policies?  
* How do you configure account lockout policies?

---

# **PART 3 — WINDOWS SECURITY POLICIES**

### **6\. Local Security Policy**

* What is Local Security Policy?  
* What is the purpose of `secpol.msc`?  
* What are Account Policies?  
* What are Local Policies?  
* What are Security Options?  
* What is User Rights Assignment?  
* What is Advanced Audit Policy Configuration?

### **7\. User Rights Assignment**

Research what each permission allows.

* Access this computer from the network  
* Allow log on locally  
* Allow log on through Remote Desktop Services  
* Deny access to this computer from the network  
* Deny log on locally  
* Deny log on through Remote Desktop Services  
* Back up files and directories  
* Restore files and directories  
* Shut down the system  
* Debug programs  
* Manage auditing and security log  
* Take ownership of files or other objects

For each:

* What does this right allow?  
* Which users or groups should have it?  
* What security problems could occur if assigned incorrectly?  
* How do you inspect and configure it?

### **8\. Security Options**

* What are Interactive Logon policies?  
* What is the purpose of displaying a logon message?  
* What is Machine Inactivity Limit?  
* What is User Account Control (UAC)?  
* What is Anonymous Access?  
* What is LAN Manager Authentication?  
* What is NTLM?  
* What is SMB signing?  
* What are network security policies?  
* What is the purpose of restricting anonymous access?

### **9\. Group Policy**

* What is Group Policy?  
* What is a Group Policy Object (GPO)?  
* What is Group Policy Management?  
* What is the difference between local and domain Group Policy?  
* What is a domain organizational unit (OU)?  
* How are GPOs linked?  
* What is Group Policy inheritance?  
* How do you inspect applied policies?  
* What does `gpupdate /force` do?  
* What does `gpresult /r` do?

---

# **PART 4 — WINDOWS DEFENDER AND FIREWALL**

### **10\. Microsoft Defender Antivirus**

* What is Microsoft Defender?  
* What is real-time protection?  
* What is cloud-delivered protection?  
* What are security intelligence updates?  
* What are scheduled scans?  
* What are antivirus exclusions?  
* Why can unauthorized exclusions be dangerous?  
* What is tamper protection?  
* How do you inspect Defender's status?  
* How do you perform an antivirus scan?  
* How do you inspect detected threats?

### **11\. Windows Defender Firewall**

* What is a firewall?  
* What is the difference between inbound and outbound traffic?  
* What are inbound firewall rules?  
* What are outbound firewall rules?  
* What is a firewall profile?  
* What is a Domain Profile?  
* What is a Private Profile?  
* What is a Public Profile?  
* What is the difference between Allow and Block?  
* What is a port?  
* What is a protocol?  
* What is firewall logging?  
* How do you inspect firewall rules?  
* How do you identify unnecessary firewall rules?  
* How do you preserve rules required by server applications?

---

# **PART 5 — WINDOWS SERVICES AND PROCESSES**

### **12\. Windows Services**

* What is a Windows service?  
* What is the difference between a service and a process?  
* What is Automatic startup?  
* What is Automatic (Delayed Start)?  
* What is Manual startup?  
* What is Disabled startup?  
* What is the difference between Running and Stopped?  
* How do you inspect a service?  
* How do you identify suspicious services?  
* How do you determine whether a service is required?  
* What are service dependencies?  
* What can happen if you disable an essential service?

### **13\. Important Services to Research**

Research the purpose, security implications, and server dependencies of:

* Active Directory Domain Services  
* DNS Server  
* DHCP Server  
* Windows Defender Antivirus  
* Windows Firewall  
* Windows Event Log  
* Windows Update  
* Remote Desktop Services  
* Print Spooler  
* Remote Registry  
* Server  
* Workstation  
* Netlogon  
* Kerberos Key Distribution Center  
* World Wide Web Publishing Service  
* DHCP Client  
* DNS Client  
* Remote Procedure Call (RPC)

Also research potentially unnecessary services:

* Telnet  
* SSDP Discovery  
* UPnP Device Host  
* Fax  
* WebClient  
* SNMP Service

---

# **PART 6 — SERVER ROLES AND FEATURES**

### **14\. Server Roles Fundamentals**

* What is a server role?  
* What is a server feature?  
* How do you view installed roles?  
* How do you install a server role?  
* How do you remove a server role?  
* Why should you inspect the README before removing roles?  
* What are role dependencies?

### **15\. Active Directory Domain Services (AD DS)**

* What is Active Directory?  
* What is AD DS?  
* What is a domain controller?  
* What is a domain?  
* What is a forest?  
* What is a tree?  
* What is an Organizational Unit (OU)?  
* What is Active Directory Users and Computers?  
* What are domain users?  
* What are domain computers?  
* What are domain groups?  
* What is the difference between local and domain administrators?  
* What are Domain Admins?  
* What are Enterprise Admins?  
* What are Schema Admins?  
* What is Kerberos authentication?  
* What is LDAP?  
* How do you inspect domain accounts?  
* How do you inspect group memberships?  
* How do you identify unauthorized domain accounts?

### **16\. Domain Name System (DNS)**

* What is DNS?  
* Why do servers need DNS?  
* What is a DNS zone?  
* What is a Forward Lookup Zone?  
* What is a Reverse Lookup Zone?  
* What is an A record?  
* What is an AAAA record?  
* What is a CNAME record?  
* What is an MX record?  
* What is a PTR record?  
* What is a DNS forwarder?  
* What is dynamic DNS?  
* What are DNS zone transfers?  
* What is DNS Manager?  
* How do you inspect DNS records?  
* How do you troubleshoot DNS?

### **17\. Dynamic Host Configuration Protocol (DHCP)**

* What is DHCP?  
* Why do computers need DHCP?  
* What is a DHCP scope?  
* What is an IP address pool?  
* What is a DHCP lease?  
* What is a reservation?  
* What is a DHCP exclusion?  
* What is a DHCP option?  
* What is DHCP authorization?  
* What is DHCP Manager?  
* How do you inspect scopes?  
* How do you inspect leases?  
* How do you inspect reservations?  
* How do you troubleshoot DHCP?

### **18\. Internet Information Services (IIS)**

* What is IIS?  
* What is a web server?  
* What is a website?  
* What is an application pool?  
* What is a website binding?  
* What is HTTP?  
* What is HTTPS?  
* What is SSL/TLS?  
* What is an SSL certificate?  
* What is directory browsing?  
* What is anonymous authentication?  
* What is Windows authentication?  
* What is IIS Manager?  
* How do you inspect websites?  
* How do you inspect application pools?  
* How do you inspect IIS logs?  
* How do you identify unauthorized websites?

### **19\. File and Storage Services**

* What are File and Storage Services?  
* What is a file server?  
* What is a network share?  
* What is SMB?  
* What is the difference between SMBv1 and SMBv2/3?  
* What are NTFS permissions?  
* What are share permissions?  
* What is the difference between NTFS and share permissions?  
* What is inheritance?  
* What is the principle of least privilege?  
* How do you inspect shared folders?  
* How do you inspect folder permissions?  
* How do you identify unauthorized shares?

---

# **PART 7 — NETWORK SECURITY**

### **20\. Networking Fundamentals**

* What is an IP address?  
* What is IPv4?  
* What is IPv6?  
* What is a subnet mask?  
* What is a default gateway?  
* What is DNS configuration?  
* What is DHCP?  
* What is a MAC address?  
* What is a network adapter?  
* What is a port?  
* What is TCP?  
* What is UDP?  
* What is the difference between TCP and UDP?  
* What is the OSI model?  
* What is the difference between public and private IP addresses?

### **21\. Network Protocols and Security**

* What is SMB?  
* What is SMBv1?  
* What is SMB signing?  
* What is LLMNR?  
* What is NetBIOS?  
* What is NTLM?  
* What is Kerberos?  
* What is FTP?  
* What is SFTP?  
* What is TFTP?  
* What is Telnet?  
* What is SSH?  
* What is RDP?  
* What is HTTP?  
* What is HTTPS?  
* What is the security risk of unencrypted protocols?  
* How do you inspect network configuration?  
* How do you inspect listening ports?

### **22\. Important Network Commands**

Understand what each command does and how to interpret its output.

* `ipconfig /all`  
* `ipconfig /displaydns`  
* `ping`  
* `tracert`  
* `nslookup`  
* `netstat -ano`  
* `arp -a`  
* `hostname`  
* `whoami`  
* `route print`

---

# **PART 8 — FILE SYSTEM AND PERMISSIONS**

### **23\. NTFS Security**

* What is NTFS?  
* What are file permissions?  
* What are folder permissions?  
* What is Full Control?  
* What is Modify?  
* What is Read & Execute?  
* What is List Folder Contents?  
* What is Read?  
* What is Write?  
* What is permission inheritance?  
* What is an Access Control List (ACL)?  
* What is the Everyone group?  
* What is the principle of least privilege?  
* How do you inspect file permissions?  
* How do you inspect inherited permissions?  
* Why should system-folder permissions not be changed randomly?

### **24\. Important Directories**

Research what each directory contains and why it matters.

* `C:\Windows`  
* `C:\Program Files`  
* `C:\Program Files (x86)`  
* `C:\Users`  
* `C:\Users\Public`  
* `C:\Windows\System32`  
* `C:\Windows\Temp`  
* User Desktop directories  
* User Downloads directories  
* User Documents directories

---

# **PART 9 — SYSTEM MANAGEMENT AND INVESTIGATION**

### **25\. Windows Registry**

* What is the Windows Registry?  
* What is Registry Editor?  
* What is HKEY\_LOCAL\_MACHINE?  
* What is HKEY\_CURRENT\_USER?  
* What is HKEY\_USERS?  
* What is HKEY\_CLASSES\_ROOT?  
* What is HKEY\_CURRENT\_CONFIG?  
* What are registry keys?  
* What are registry values?  
* What are registry data types?  
* What is a DWORD?  
* What is a string value?  
* How do you inspect registry settings?  
* Why should registry changes be backed up?  
* What security settings are commonly controlled through the registry?

### **26\. Startup Programs and Scheduled Tasks**

* What are startup applications?  
* What is Task Manager's Startup section?  
* What is Task Scheduler?  
* What is a scheduled task?  
* What is a task trigger?  
* What is a task action?  
* What account can a scheduled task run under?  
* How do you inspect scheduled tasks?  
* How do you inspect task actions?  
* How do you identify suspicious scheduled tasks?  
* How do you investigate unexpected scripts?  
* How do you inspect startup programs?

### **27\. Event Viewer and Auditing**

* What is Event Viewer?  
* What are Windows Logs?  
* What is the Security log?  
* What is the System log?  
* What is the Application log?  
* What is an event ID?  
* What is an audit policy?  
* What is successful logon auditing?  
* What is failed logon auditing?  
* What is account management auditing?  
* What is privilege-use auditing?  
* What is object-access auditing?  
* How do you filter events?  
* How do you identify suspicious account activity?  
* How do you investigate unexpected shutdowns?  
* How do you investigate service changes?

---

# **PART 10 — FORENSICS AND CYBERPATRIOT INVESTIGATION**

### **28\. Digital Forensics Fundamentals**

* What is digital forensics?  
* What is a forensic artifact?  
* What is file metadata?  
* What are timestamps?  
* What is a file hash?  
* What is a Windows event log?  
* What is PowerShell history?  
* What are browser artifacts?  
* What is the Recycle Bin?  
* What is the purpose of investigating suspicious files?  
* How do you preserve evidence before making changes?

### **29\. Forensic Investigation Locations**

Learn what information may be found in:

* Desktop folders  
* Documents folders  
* Downloads folders  
* Public folders  
* Recycle Bin  
* Event Viewer  
* Scheduled Tasks  
* PowerShell history  
* Windows Temp  
* IIS logs  
* DNS logs  
* User profiles  
* Installed program records  
* Service configurations

### **30\. Suspicious Files and Scripts**

* What is an executable file?  
* What is a batch file?  
* What is a PowerShell script?  
* What is a `.ps1` file?  
* What is a `.bat` file?  
* What is a `.cmd` file?  
* What is a `.vbs` file?  
* What is a file extension?  
* How do you display file extensions?  
* How do you inspect file properties?  
* How do you identify a suspicious script?  
* How do you investigate a script's purpose?  
* How do you identify the user associated with a file?  
* How do you identify the location of a suspicious file?

---

# **PART 11 — POWERSHELL AND COMMAND LINE**

### **31\. PowerShell Fundamentals**

* What is PowerShell?  
* What is the difference between PowerShell and Command Prompt?  
* What is an administrative PowerShell session?  
* What is a cmdlet?  
* What is a parameter?  
* What is a pipeline?  
* What is an object?  
* What is the purpose of `Get-Help`?  
* What is the purpose of `Get-Command`?  
* How do you filter PowerShell output?  
* How do you select specific properties?  
* How do you interpret command output?

### **32\. Important PowerShell Commands**

Learn what each command does, its output, and when to use it.

* `Get-LocalUser`  
* `Get-LocalGroup`  
* `Get-LocalGroupMember`  
* `Get-Service`  
* `Get-Process`  
* `Get-NetFirewallProfile`  
* `Get-NetFirewallRule`  
* `Get-SmbShare`  
* `Get-SmbServerConfiguration`  
* `Get-WindowsFeature`  
* `Get-HotFix`  
* `Get-MpComputerStatus`  
* `Get-ScheduledTask`  
* `Get-EventLog`  
* `Get-WinEvent`  
* `Get-ComputerInfo`  
* `Get-ExecutionPolicy`  
* `Get-ChildItem`  
* `Get-Content`  
* `Get-FileHash`

---

# **PART 12 — UPDATES AND REMOTE ACCESS**

### **33\. Windows Updates**

* What are Windows Updates?  
* What is a security update?  
* What is a cumulative update?  
* What is a feature update?  
* What is a hotfix?  
* How do you inspect installed updates?  
* How do you check for pending updates?  
* What is Windows Update?  
* Why is patch management important?  
* How do you investigate failed updates?

### **34\. Remote Desktop and Remote Administration**

* What is Remote Desktop Protocol (RDP)?  
* What is Remote Desktop Services?  
* What is Remote Desktop Users?  
* How do you inspect Remote Desktop settings?  
* How do you inspect Remote Desktop permissions?  
* What is Remote Assistance?  
* What are remote administration tools?  
* What are the security risks of unauthorized remote access?  
* What is the purpose of restricting remote access?  
* How do you identify unauthorized remote-access applications?

---

# **PART 13 — CYBERPATRIOT COMPETITION STRATEGY**

### **35\. Understanding the Competition Image**

* How do you read the README?  
* How do you identify required users?  
* How do you identify required software?  
* How do you identify required services?  
* How do you identify prohibited applications?  
* How do you identify special restrictions?  
* How do you distinguish an actual vulnerability from a required configuration?  
* How do you keep track of changes?  
* How do you avoid accidentally breaking the server?

### **36\. Competition Workflow**

* Learn how to inspect the machine before changing anything.  
* Learn how to prioritize important security issues.  
* Learn how to investigate forensic questions.  
* Learn how to secure user accounts.  
* Learn how to inspect local and domain groups.  
* Learn how to review security policies.  
* Learn how to inspect services.  
* Learn how to review firewall rules.  
* Learn how to inspect server roles.  
* Learn how to investigate suspicious files.  
* Learn how to verify changes.  
* Learn how to check competition scoring.  
* Learn how to communicate changes with teammates.

---

# **FINAL TEAM KNOWLEDGE CHECK**

Before considering our research complete, every team member should be able to:

* Explain the difference between Windows 11 and Windows Server 2022\.  
* Navigate the important administration tools.  
* Explain users, groups, and administrator privileges.  
* Configure and explain password policies.  
* Understand Local Security Policy.  
* Explain User Rights Assignment.  
* Understand Windows Defender and Firewall.  
* Identify unnecessary or suspicious services.  
* Explain the purpose of AD DS.  
* Explain DNS and DHCP.  
* Explain IIS.  
* Understand file sharing and NTFS permissions.  
* Inspect network configurations.  
* Understand the Windows Registry.  
* Investigate scheduled tasks.  
* Navigate Event Viewer.  
* Identify suspicious files and scripts.  
* Use basic PowerShell commands.  
* Investigate forensic questions.  
* Complete a Server 2022 practice image without relying entirely on a guide.

---

## **RESEARCH NOTES**

**Topic:** \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**What we learned:**

---

---

---

**Important commands or tools:**

---

---

**What we still don't understand:**

---

---

**Who researched this topic:** \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

**Date completed:** \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

---

**TEAM GOAL:**

Our goal is not to memorize every setting. Our goal is to understand Windows Server 2022 well enough to recognize security problems, investigate them, make appropriate corrections, and verify our work independently.

