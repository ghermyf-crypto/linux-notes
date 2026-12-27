# aduitd notes

## configureing the linux audit daemon (auditd)

#We will add the rule to the /etc/audit/rules.d/audit.rules
#we will use echo and tee commands to add our rules to the file

```
sudo echo "-w /etc/login.defs -p wa -k login_defs_changes" | sudo tee -a /etc/audit/rules.d/audit.rules
```

### command break down
-w /etc/login.defs: Specifies the file path to watch.
-p wa: Sets the permissions to audit. w is for write access, and a is for attribute changes.
-k login_defs_changes: Assigns a custom key login_defs_changes to these audit events, making them easy to search for later.
For the new rule to take effect, you must restart the auditd service.

## Generate and Review Audit Logs for Policy Enforcement

#to test if auditd is working simply touch the login.defs file 

```
sudo touch /etc/login.defs
```

#this action should have created a event in the audit log 
#the logs are stored in ```/var/log/login.defs```
#to sreach them use the ```ausearch``` command with a key we defiend before hand

```
sudo ausearch -k login_defs_changes
```

#the output should contain 1 or more stuff realted to the touch command 
#note: time stamps and id will varry

```
----
time->Tue Dec 12 08:35:15 2023
type=PROCTITLE msg=audit(1702370115.321:101): proctitle=746F756368002F6574632F6C6F67696E2E64656673
type=PATH msg=audit(1702370115.321:101): item=0 name="/etc/login.defs" inode=131409 dev=00:1e mode=0100644 ouid=0 ogid=0 rdev=00:00 nametype=NORMAL cap_fp=0 cap_fi=0 cap_fe=0 cap_fver=0 cap_frootid=0
type=CWD msg=audit(1702370115.321:101): cwd="/home/labex/project"
type=SYSCALL msg=audit(1702370115.321:101): arch=c000003e syscall=257 success=yes exit=3 a0=ffffff9c a1=7ffc62e212d0 a2=90800 a3=0 items=1 ppid=1102 pid=1125 auid=1000 uid=0 gid=0 euid=0 suid=0 fsuid=0 egid=0 sgid=0 fsgid=0 tty=pts0 ses=3 comm="touch" exe="/usr/bin/touch" key="login_defs_changes"
```




