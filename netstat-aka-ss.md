# port inspection and active conetions on linux 

#for this we will use netstat
#this is a depercated tool but it still good to learn
#for modern linux verisons we use ss 

## installing netstat


#install netstat with apt
#notice netstat comes from a package libary called net-tools
#so therefore to get netstat we need to install net-tools

```
sudo apt install net-tools
```

----------------------------------------------------------------------


## listing all active and listenig sockets with netstat


#to list all active and listining sockets with netstat type:

```
netstat -a 
```

#in this commmand the -a flag means all
#this command lists all tcp and udp and unix domain sockets

### examin the structure of the sockets

#the output should look somthing like this 

```
Active Internet connections (servers and established)
Proto Recv-Q Send-Q Local Address           Foreign Address         State
tcp        0      0 0.0.0.0:ssh             0.0.0.0:*               LISTEN
tcp        0      0 localhost:6010          0.0.0.0:*               LISTEN
tcp        0     52 labex-vm:ssh            192.168.0.10:54321      ESTABLISHED
tcp6       0      0 [::]:http-alt           [::]:*                  LISTEN
udp        0      0 0.0.0.0:bootpc          0.0.0.0:*
...
Active UNIX domain sockets (servers and established)
Proto RefCnt Flags       Type       State         I-Node   Path
unix  2      [ ]         DGRAM                    23456    /run/systemd/notify
unix  2      [ ACC ]     STREAM     LISTENING     34567    /tmp/.X11-unix/X0
...
```

#note: the exact details will varry


### explaion

#Proto: The protocol used by the socket, such as tcp (for TCPv4), tcp6 (for TCPv6), or udp.


#Local Address/Loopback: Your system's IP address and the port number it is using for this connection.
#The port is the number after the colon (:). An address of 0.0.0.0 or [::]
#means the port is listening on all available network interfaces on your machine.


#ESTABLISHED: A connection is active and data can be transferred between the local and foreign addresses.


#Other states like TIME_WAIT or CLOSE_WAIT relate to the process of closing a TCP connection.

#note: this is a direct look at the transport layer for the tcip model

----------------------------------------------------------------------

## filtering tcp and udp ports

#do see services linked to ports we need to run this command as sudo 
#and this will allow us to identify what services are linked to ports


### viewing tpc and udp ports assigned with services 

#to do this we wont use ```netstat -a ``` we will use a more focased version	

```
sudo netstat -tulpn
```
#or if u dont know what port numbers are linked to said port drop the n
```
sudo netstat -tulp
```

### what do the flags mean?

#### t: Displays TCP connections.
#### u: Displays UDP connections.
#### n: Displays numerical addresses.
#### p: Shows the process ID (PID) and name of the program to which the socket belongs


#if done right the output should look like this

```
Active Internet connections (only servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State       PID/Program name
tcp        0      0 127.0.0.53:53           0.0.0.0:*               LISTEN      779/systemd-resolve
tcp        0      0 0.0.0.0:22              0.0.0.0:*               LISTEN      3422/sshd
udp        0      0 127.0.0.53:53           0.0.0.0:*                           779/systemd-resolve
```

#note: the syntax is the same for ss

----------------------------------------------------------------------

## to look for speficaly tpc or udp active conections use these options:


### for udp use the following commands:

#without port numbers
```
sudo netstat -upl
```
#with port numbers

```
sudo netstat -upln
```
#note: this is the same sytax for ss

----------------------------------------------------------------------

## viewing tcp active conntions 

### for tdp use the following command:

#with port numbers
```
sudo netstat -tlpn
```

#without port numbers
```
sudo netstat -tpl
```

#note: this is the same syntax for ss
