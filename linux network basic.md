# Linux networking


## installing dhcp

```
sudo apt-get install -y isc-dhcp-client
```

## configreing a static ip addr


#assign a new static ip addr with a subnet mask to the eth0 interface

```
sudo ip a add 192.168.1.10/24 dev eth0
```

#this adds a static ip now test it with

```
ip a show eth0
```

#this show the ip addr for the eth0 interface


## set a deafut gateway(kinda important)

#usaly the dearut gayway its added by deafult
#but we can just add a second one 


#adding a deafult gayway

```
sudo ip route add default via 192.168.1.1 dev eth0 metric 200
```
#this deafult gayway has a metric of 200 
#that means it will not be pitorized 


#verity this works with ```ip r```

```
ip r
```

#this is complex
#but there should be 2 lines with deafault on it

#use the ```ping``` command to test if it works 

```
ping -c 3 192.168.1.1
```

#expected output

```
PING 192.168.1.1 (192.168.1.1) 56(84) bytes of data.
From 192.168.1.10 icmp_seq=1 Destination Host Unreachable
From 192.168.1.10 icmp_seq=2 Destination Host Unreachable
From 192.168.1.10 icmp_seq=3 Destination Host Unreachable

--- 192.168.1.1 ping statistics ---
3 packets transmitted, 0 received, +3 errors, 100% packet loss, time 2039ms
```


## install dhcp client 



#to do this refecence the first part of the notes regarding it


#start by checking the dhcp version 

```
sudo dhclient -r eth0
```


#now get a new lease form the dhcp service

```
sudo dhclient eth0
```


#verfiy it work by viewing the eth0 interface

```
ip a show eth0
```