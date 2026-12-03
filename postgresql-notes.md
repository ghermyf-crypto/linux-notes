# PostgressSQL



# System Bench Marks
#this is the insdury stadered for security settings and config for services 
 

web site for this:
https://downloads.cisecurity.org/#/

1.)overview general info and tos

2.)defititions

if it says aduomated do script can be run 
if it says manual u cant do it ur self


# Recommendations
#this is where th benchmarks starts

# example

#app security
apt isntall postgressql
#1.2 and 1.1 are just installing

#enable it in sysctl

# concepts

#data base cluster
#A data base cluster is just a buncher of data bases inside one bigger one

# Audit
#when postgressql is installed 

#it needs to be incated by root and crate the data base cluster

#run this as root

```
PGSETUP_INITDB_OPTIONS="-k" /usr/pgsql-14/bin/postgresql-14-setup initdb
#check suming is enabled with the PGSETUP+INITDB_OPTIONS='-k'
```

# Verify That 'PGPASSWORD' is Not Set in Users' Profiles

#pgpasswd

@this is a tool for minpulating the passwds of postgress sql the passwds are clearn text


# section 2.1
# the mask
@this makes it so that i dont need to do chmod everytime i use it

#the umask must be 0077

#to do this login in with su into the postgress account
```
su - postgres
```

#then run the umask command

```
umask
```

#this command lists the umask

#then cd into the home dir of the postgres usr

#list everything in dir

```
ls -ld .{bash_profile,profile,bashrc}
```

#then echo 077 umask into the .bash_profile file

```
echo "umask 077" >> .bash_profile
```
#then run the umask command to find the umask

```
umask
```
