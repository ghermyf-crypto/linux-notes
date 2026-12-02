# Nginx install

#To install nginx install:
sudo apt update&&sudo apt install nginx -y

#To check nginx version run:
nginx -v


# Nginx starting

#Nginx service starting:
sudo service nginx status

#Nginx service start
sudo service nginx start

#Nginx will allways run off port 80 by deafult
#so after starting it allways check for open ports
#if port 80 is not enabled configre the firewall to allow port 80 tcp

# Testing nginx 

#use curl to test if nginx is enabled
curl localhost or curl -I localhost


# Seting up a website

#make the directoy for the site
sudo mkdir -p /var/ww/site1

#make it so u own the directory
sudo chown -R %USER:$USER /var/www/site1

#make the site file useing txt editor of choice
vim /var/www/site1/index.html


# Making config files


#cd into nigix config dir
cd /etc/nginx/conf.d/

#make the file for the site
sudo touch site1.conf


#make shure that it have been made
ls -l site1.conf


# Adding contencs to the config file


#common stuff for the .conf file
server { ... }: Defines a new server block (a distinct website).

listen 80;: Tells Nginx to listen for standard web traffic (HTTP) on port 80.

server_name site1.test;: Crucial Step. This is the domain name Nginx listens for. If a request comes in for "site1.test", this block takes charge.

That is what lets one Nginx instance host multiple sites. Different server_name values can point to different document roots, application backends, or behaviors.

root /var/www/site1;: Tells Nginx where the files for this site are located on the disk.

index index.html;: Specifies the default file to serve if the user doesn't ask for a specific page.

location / { ... }: This block handles how files are found. The try_files line basically says: "Try to find the file; if it's not there, show a 404 Not Found error."


#example of the conf file
server { #this line defines the server
    listen 80; #this line tell what port to listen on
    server_name site1.test; #this is where the domain is defined 

    root /var/www/site1; #this is the root site
    index index.html; #this is the deafult html page for the server

    location / { #this is how files are loacted in the server
        try_files $uri $uri/ =404; #this is the 404 page not found error
    } #closed the location function
} #closed the server funtion

#every line should end with semi collens and remeber to close the function

#to create a new site just make another file and pick a new domain name

#When a request reaches nginx it matches the requests destination ip address and the port to the listen directives and it uses dns to defetify the domain

#the try file is $uri $uri/ =404 if the derectory doesn't exist it returns the 404 error


# Loading the config files and testing them


#to test nginx
sudo nginx -t 
#if it returns syntax is ok test is successful the config file
#if it returns a error go and check if the line it returned and fix it

# Testing nginx

#reload the site instead of stop and starting it
sudo service nginx reload

#check if it works 
curl -I https://site1.test

#to give ur site make it so /etc/hosts has 
127.0.0.1 site1.test


# Summary
Set up a document root: A dedicated directory for your website's files.
Create a Server Block: A configuration file in /etc/nginx/conf.d/ that maps a domain name to that directory.
Validate and Reload: Checking for syntax errors before applying changes.
