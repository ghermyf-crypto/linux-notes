# dns

## Local DNS

### inspecting the ```/etc/hosts```

#get the ```/etc/hosts```

```
more /etc/hosts
```

#### what does it mean

127.0.0.1 localhost
#Its the most comon entry 
#this is the loopback address/localhost
#This is crutial for a functioning system
#This allow the system to talk to it self 

Lines staring with # 
#these mean comments
#the system doesn't see these lines

IPv6 entrys: ::1 ip6-localhost
#This is IPv6 this is a network configeration
#The example is what a IPv6 loopback could look like

## add a custom host entry 

#open the file with your text editor of choice 

```
vim /etc/hosts
```

# then at the end of the file add what ever network conferation u need

```
#example
192.168.1.100 myfictionalserver.local
```

#this tells your system when it see myfictionalserver.local it should reference 192.168.1.100


### verrfiying a host entry

#to verrfiy a host entry u can use the grep command to do so 

```
#grep
grep -n "myfictionalserver.local" /etc/hosts
```

#you can also use getent

```
getent hosts myfictionalserver.local
```

#their outputs should look simlar

execpted output:
```
192.168.1.100   myfictionalserver.local
```

## pinging a hostname

#when u ping a hostname the system goes and resolves that name into a ip
#to test use the ```ping``` command

```
ping -c 4 myfictionalserver.local
```
#the output should show that it could ping the server
#it doesn't matter if it goes through or not 
#also long as the hostname is resolved it fine
#this is how we know that the ip address was mapped to the hostname

## Removing Custom Entrys to Restore the Entry to a Clean State

#open the file with ur text editor of choice
#navgate to the custom entry and deleat it or commiting it out(recomended)

### nano
#go to the line that u want to deleate and use ```ctrl+k```
#then save and exit with ```ctrl+x```

# to verrfiy try pinging the host name 
#it should output:

```
ping: myfictionalserver.local: Name or service not known
```
