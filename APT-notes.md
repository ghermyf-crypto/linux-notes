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

# how to fix a 404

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

#then run apt update and look for 404
```
sudo apt update | grep '404'
```

#if it doesn't appear then thats good
#if it does ur ded

# To Fix a cdrom error

#edit the source files
```
sudo vi /etc/apt/sources.list
```
#find the line with cdrom in it
#and comit it out

#run apt update to update teh chace
```
sudo apt update
```
# another way to fix a broken gpg key

#download the missing key 
```
sudo apt-key adv --keyserver keyserver.ubuntu.com --recv-keys 871920D1991BC93C
```

#adn run aot update
```
sudo pat update
```
# how to fix a motizalla i386 error

#edit the motizalla config files
```
sudo vi /etc/apt/sources.list.d/mozilla.list
```
#edit these linuxsto look like this
```
deb [arch=amd64 signed-by=/etc/apt/keyrings/mozilla.gpg] https://packages.mozilla.org/apt mozilla main
```

#then run apt update to update the chace file for apt
```
sudo apt update
```

# how to fix a missing mozilla key


#check if the dir for keyring storeage exists

```
sudo install -d -m 0755 /etc/apt/keyrings
```

#its there are not error message thats good

#downlaod and import the mozilla keysigning repo and save it

```
wget -q https://packages.mozilla.org/apt/repo-signing-key.gpg -O- | gpg --dearmor | sudo tee /etc/apt/keyrings/packages.mozilla.org.gpg > /dev/null
```

#this is secful if the thing is written to /etc/apt/keyrings/packages.mozilla.org.gpg

#so to verify check it with cat

```
cat /etc/apt/sources.list.d//mozilla.list
```
#now update the package source list with apt update

```
sudo apt update
```



#scrip for rewriting the config file compleatly ubtunu 24.04
```
sudo tee /etc/apt/sources.list.d/ubuntu.sources > /dev/null <<'EOF'
Types: deb
URIs: http://us.archive.ubuntu.com/ubuntu/
Suites: noble noble-updates noble-backports
Components: main restricted universe multiverse
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg

Types: deb
URIs: http://security.ubuntu.com/ubuntu/
Suites: noble-security
Components: main restricted universe multiverse
Signed-By: /usr/share/keyrings/ubuntu-archive-keyring.gpg
EOF
```
