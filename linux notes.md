

## **Linux Checklist**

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

# Apt source lists for differnt os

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

Our goal is not to memorize every setting. Our goal is to understand Windows Server 2022 well enough to recognize security problems, investigate them, make appropriate corrections, and verify our work independently.

