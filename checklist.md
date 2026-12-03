# **Linux Checklist**


## 1\. ReadMe

## 2\. Forensics

### 2.5\. Get scripts with git 

## 3\. Run update in background

## 4\. Unauthorized users/User Auditing

## 5\. Configure passwords

## 6\. Prohibited software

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

## 7\. SSH and critical services

### 7.5\. configure /etc/systcl.d
#### edit the config file for this 

## 8\. Configure apache and web services

### 8.5\. Now do Pam and login.defs

###### edit their respective config files

## 9\. Secure services like LightDM by disabling guest login

How to Secure Light DM:

```
sudo vi /etc/lightdm/lightdm.conf.d/50-no-guest.conf
in this file disallow enter edit mode and make allow-guest=false 
```

## 10\. Disable adm/root login

## 11\. Firewall

## 12\. Media files that are prohibited

## 13\. Check for backdoors

- [ ] Tini.exe  
- [ ] JavaScript Backdoors  
- [ ] Netcad  
- [ ] DarkComet RAT  
- [ ] VNC

## 14\. BitTorrent Clients

- [ ] Transmission  
- [ ] Deluge  
- [ ] qBitTorrent  
- [ ] uTorrent  
- [ ] BitTorrent  
- [ ] Vuze  
- [ ] KTorrent  
- [ ] FrostWire  
- [ ] aMule

## 15\. Check bashrc (Profile) in home directory  

## 16\. Enable the auditd  
```
sudo systemctl enable auditd  
sudo systemctl start auditd
```

## 17\. Do not require CTRL+ALT+DEL \[disabled\]  
```
sudo systemctl mask ctrl-alt-del.target
sudo systemctl daemon-reload

```

## 18\. Configure automatic updates   

```
sudo dpkg-reconfigure \-plow unattended-upgrades\\  
APT::Periodic::Update-Package-Lists "1";  
APT::Periodic::Unattended-Upgrade "1";  
```

## 19.Review for Any Vlun That Were Missed
