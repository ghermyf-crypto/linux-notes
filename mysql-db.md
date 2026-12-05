# MySQL database

## Starting the service


#installing mySQL database if not allreay installed

```
sudo apt update&&sudo apt install mysql-server -y
```

#now check the status of mySQL
```
sudo service mysql status
```

#or if your system has systemd installed use systemctl
```
sudo systemctl status mysql
```

#start the service

```
sudo service mysql start
```
#or if u have systemd installed

```
sudo systemctl start mysql
```

#now wait for the command to run and check the status


## accesing mysql


#to acces the mysql shell run this:

```
sudo mysql -u root
```

#this command NEEDS sudo due to the fact ur conecting to it as root

#the shell for mysql should look like this:
```
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 37
Server version: 10.6.18-MariaDB-0ubuntu0.22.04.1 Ubuntu 22.04

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MariaDB [(none)]> 
```

#to exit the mysql termainal use the exit command

```
EXIT;
```

#MariaDB prompt indicates ur to MariaDB a fork of mysql and not in any given data base

## what is MariaDB?

#MariaDB is a fork of mysql made by the offical devs 

#MariaDB was made so that a truly open source version of mysql would allways be avaables

#it is highly compatable  with mysql with some slice of life improvements

#Many linux distors use MariaDB aposed to mysql as the deafult sql database due it its imporments and it being open source


## Exploring System Databases


#When your in the normal shell
 
#to explore databases to and enter this into your shell:

```
sudo mysql -u root -e "SHOW DATABASES;" | tee /home/labex/project/system_databases.txt
```


### What do the flags do?


#The ```-e``` option tell mysql to execurete the sql statemetn fomr the terminal instead the the mysql termainal


#the ```tee``` command saves a copy of the output to what every u spefied

#in this case it the /home/labex/project/system_databases.txt

#this makes the reslut easier to view in later on



#when you type in the command out should see the output looking like this

```
Database
information_schema
mysql
performance_schema
sys
```

### what does the dataabses mean

#infomation_schema: this one provides the abitly to view database metadata

#mysql: the data base that stores the basic sql info and is required for the operation of mysql

#performance_schema: this one lets u see the interal execution of the serice at runtime

#sys: this one contaions a set of objects that help devlopers interptert the data gathered by performance_schema


# my notes will only focas on my mysql database


#to list teh tables in the mysql database u need to use the mysql commmand with SHOW TABLES;

```
sudo mysql -u root -e "USE mysql; SHOW TABLES;" | tee /home/labex/project/mysql_tables.txt
```

#this command outputs along list of tables 
#with the tee command you have redirected it to a file called mysql_tables.txt


## Examing the data in a system table


#now that we have seen the system tables
#we need to examine the data in one of the databases 


#conect to the mysql shell 

```
sudo mysql -u root
```
#after the mariaDB prompt apperarrs go to the mysql database

```
USE mysql;
```

#now if we want to look at the user tabe

```
DESCRIBE user;
```

#the output should look like this

```
+-------------+-----------+------------------+
| User        | Host      | password_expired |
+-------------+-----------+------------------+
| mariadb.sys | localhost | Y                |
| root        | localhost | N                |
| mysql       | localhost | N                |
+-------------+-----------+------------------+
3 rows in set (0.001 sec)
```

#What is the user tabe? how do i read it?

@the user table is a table of all the mysql users and it contaion info about them
@such as the username of every account 
@the host mechine the user is allow to conect from
@and weather the passwd was changed


# mySQL user and privlage mangament



#conect to mySQL

```
sudo mysql -u root
```

#then enter my mysql database

## now lets make the userswith differnt acces permtions


#user that can only conect from localhost

```
CREATE USER 'hr_user'@'localhost' IDENTIFIED BY 'hr123';
```

#make a user that can connect from any host

```
CREATE USER 'reports_user'@'%' IDENTIFIED BY 'reports123';
```

#make a user with no password
```
CREATE USER 'intern'@'localhost';```
```
## What does each section do?

### acces and conection
#the @'localhost' restricts connections to the local mechine only
#the @'%' allows conections from any place anywear



### setting passwds

#to set a account with no passwd leave otu the ```IDENTIFIED BY``` section and end the command there


## checking users


#to check the users we made we will use the ```SELECT User``` command
```
SELECT User, Host FROM mysql.user;
```
#the out put should look like this:

```
+--------------+-----------+
| User         | Host      |
+--------------+-----------+
| reports_user | %         |
| hr_user      | localhost |
| intern       | localhost |
| mariadb.sys  | localhost |
| mysql        | localhost |
| root         | localhost |
+--------------+-----------+
```


# changeing exisiting user info


#to change info pertaining to existing users 


#to change a user passwd

```
SET PASSWORD FOR 'intern'@'localhost' = PASSWORD('intern123');
```

#forceing user to change password on next login

```
ALTER USER 'hr_user'@'localhost' PASSWORD EXPIRE;
```

#removing a users

```
DROP USER 'reports_user'@'%';
```

#after making these changes change the user list

```
SELECT USER, Host FROM mysql.user;
```


## Basic Privilege Management

#lets give teh HR user some basic perms

#we will give him insert privileges on a table

```
GRANT SELECT, INSERT ON company_db.employees TO 'hr_user'@'localhost'
```


#verry the users privalgeswith the ```SHOW GRANTS``` comand

```
SHOW GRANTS FOR  'hr_user'@'localhost';
```
-------------------------------------------------------------------------------------------------------

### the GRANT command gives select permstions to a usert hey are:

	#ALL = gives every permsision to a user for a selct database
	#SELECT = allow the given user to read stuff form a database and retrieve info from it
	#INSERT = users with this perm and add new stuff to a database and new records to a table
	#UPDATE = users grandted this perm can remove records from a table
-------------------------------------------------------------------------------------------------------

#output:

```
+----------------------------------------------------------------------------------------------------------------+
| Grants for hr_user@localhost                                                                                   |
+----------------------------------------------------------------------------------------------------------------+
| GRANT USAGE ON *.* TO `hr_user`@`localhost` IDENTIFIED BY PASSWORD '*27DB7FC6D35D1F5E6A4C37473D9018DD46DC2944' |
| GRANT SELECT, INSERT ON `company_db`.`employees` TO `hr_user`@`localhost`                                      |
+----------------------------------------------------------------------------------------------------------------+
```

#MariaDB suports differnt perm levels

#Examples:

```
-- Global privileges (all databases)
GRANT CREATE USER ON *.* TO 'intern'@'localhost';

-- Database level privileges
GRANT ALL PRIVILEGES ON company_db.* TO 'hr_user'@'localhost';

-- Table level privileges
GRANT SELECT, UPDATE ON company_db.employees TO 'intern'@'localhost';

-- Column level privileges
GRANT SELECT (name, department), UPDATE (department)
ON company_db.employees TO 'intern'@'localhost';
```

#the ```*.*``` referse to all databases and tables 
#```.database*``` this refers to all tables in a spefific database this allow for more spefic controlls


## revokeing perms:

#to remove privilages sue the REVOKE command


-----------------------------------------------------------------------
	#revokeing specific privileges

```
REVOKE INSERT ON company_db.employees FROM 'hr_user'@'localhost';
```

	#revokeing all priilges

```
REVOKE ALL PRIVILEGES ON company_db.employees FROM 'intern'@'localhost';
```

---------------------------------------------------------------------

#now check for the change in perm with the SHOW  GRANTS command

```
SHOW GRANTSFOR  'intern'@'localhost' mysql.user;
```
