# APT




## how to reset the sources list by readding them


#add the repo for the correct version of ubuntu

#ubuntu is used in the example
#replace the universe part with the ubuntu softwear repo
```
sudo add-apt-repository universe
```
#then u need to add the other repos
```
sudo add-apt-repository "deb http://ubuntu.com jammy main restricted universe multiverse"
sudo add-apt-repository "deb http://ubuntu.com jammy-updates main restricted universe multiverse"
sudo add-apt-repository "deb http://ubuntu.com jammy-security main restricted universe multiverse"
sudo add-apt-repository "deb http://ubuntu.com jammy-backports main restricted universe multiverse"

```
#if that doesn't work then look up the repos and copy and paste theminto the sourcelist file

## How to Fix System When the Public Key is Missing


#make the dir the pubkey belongs to
```
sudo mkdir -p /etc/apt/keyrings
```
#get ubuntus offical pubilc signing key program

#get it from the remote server and save is as a standalone gpg file in the /etc/apt/keyring dir
```
wget -qO- "https://keyserver.ubuntu.com/pks/lookup?op=get&search=0x871920D1991BC93C" | sudo gpg --yes --dearmor -o /etc/apt/keyrings/ubuntu-archive-keyring.gpg
```

#change the perms of the new keyring file to 644
```
sudo chmod 644 /etc/apt/keyrings/ubuntu-archive-keyring.gpg
```
#now check if u changed the permsinos correctly wit ll or ls -al
```
ls -al /etc/apt/keyrings/ubuntu-archive-keyring.gpg
```
#or
```
ll /etc/apt/keyrings/ubuntu-archive-keyring.gpg
```

#Then update the cache with sudo apt update
```
sudo apt update
```

# Another way to fix broken repos

#you can deleate the old ubuntu soure dir when u added the fixed source url int he sourcelsit config file

```
sudo rm /etc/apt/sources.list.d/archive_uri-http_ubuntu_com-jammy.list
```

#make shure it did't mess up the sourceslist config file 
```
cat /etc/apt/sources.list
```
#if it is messed up them fix it 

```
sudo vi /etc/apt/sources.list
```

#then add these lines to it
```
deb http://archive.ubuntu.com/ubuntu/ jammy main restricted universe multiverse
deb http://archive.ubuntu.com/ubuntu/ jammy-updates main restricted universe multiverse
deb http://archive.ubuntu.com/ubuntu/ jammy-security main restricted universe multiverse
deb http://archive.ubuntu.com/ubuntu/ jammy-backports main restricted universe multiverse
```
