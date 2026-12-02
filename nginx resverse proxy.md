# What is a Reverse Proxy
Reverse Proxy like a receptionist at a large company. 
When you call the main number, you don't speak directly to the CEO or the support team.
 You speak to the receptionist, who asks "How can I help you?" 
 then transfers your call to the right person.
 
 
 # Making the Back End 
 #first make the directive for the reverse proxy
  mkdir -p ~/project/app
 #add the stuff the index.html file
 #then go to the directopry for the reverser proxy 
 #and start the python server backend app
 #nginx will be the entry point for this python app
 
python3 -m http.server 8000 &
#the 8000 is the port its running on and the * tell it to run in the background

#verfiy its runnning with netstat or ss

#netsat 
netstart -tuln | grep -i '8000'

#ss
ss -tuln | grep -i '8000'

#both of these commands do the same thing its jsut netstat has been phased out and is not included in the deafult linxu kernal install


# Configuring The Reverse Proxy

#edit the niginx config file 
#edit /etc/nginx/nginx.conf or /etc/nginx/sites-enabled
#when ur eding the config files go to the service block
#there will be a block that says location inside a block that is titled server
#in that location block you need to add 
    location /app {
        proxy_pass http://127.0.0.1:8000;
    }
    
    
#What does this do???
location /app: Tells Nginx to watch for requests starting with /app.

proxy_pass ...: Acts like the call transfer button. It tells Nginx: "When you get a request for /app, forward it to localhost (127.0.0.1) on port 8000."
it sould look like this:
server {
    listen 80 default_server;
    ...
    location / {
        try_files $uri $uri/ =404;
    }

    location /app {
        proxy_pass http://127.0.0.1:8000;
    }
}

#test to see if the config file is accruate
sudo nginx -t

#test the proxy 
curl http://localhost/app/ or curl -I http://localhost/app/

# Summary
Host a simple backend application using Python.
Configure Nginx with a location block for routing.
Forward traffic using the proxy_pass directive.
Verify the proxy chain using curl.
