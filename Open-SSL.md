# OPEN SSL


# Open SSL Examaple

#check what version of open ssl you have instlled
openssl versionl
#now display the help menu to see a list of available command and confirm that OpenSSL is functioning correctly
openssl help
#as a exapmle make a new file called sample.txt to use as a exaple
touch sample.txt 


vim sample.txt


#cat the file to see if the file exists
cat sample.txt




# Making a Symmetric Encryption Key




#to make the symnettic encryption key use


openssl rand -hex 32 >symmectric_key.hex 


#this makes a 32bites of random data and saves it a hexadecimal


#check the contens of the key 


#it will be a 64 character hexadecimal string #this reperesent the 256bit key


#due to the fact this key can unlock the data u must protect it


#to do this set the persmions on this to 600 or read and write ony for the owner
chmod 600 symmetrc_key.hex



#File Incrption with AES



#using the symmetric key and AES-256-CBC cipher


#AES or advanced encrypton standard with a 256 bit key is a stong enough incryption


#cbc makes it so that the new bloc kof incption depends on the previous one


openssl enc -aes-256-cbc -in sample.txt -out sample.enc -pass file:symmetric_key.hex


#File Decrpition


#to decrypt the file use openssl enc but with the -d command to enable ecryption


openssl enc -d -aes-256-cbc -in sample.enc -out sample.dec -pass file:symmetric_key.hex


#verfiy the decrition worked
#use the diff command to compare both of them
diff sample.txt sample.dec
#if the output was blank this means that the encryption was a seccess
#then cat the dac file 
cat sampel.dac
#if the output is the same as the og txt file thats good
