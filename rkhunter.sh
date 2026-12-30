#!/bin/bash
sudo apt update&&sudo apt install -y rkhunter
sudo sed -i \
  -e 's/^UPDATE_MIRRORS=0/UPDATE_MIRRORS=1/' \
  -e 's/^MIRRORS_MODE=1/MIRRORS_MODE=0/' \
  -e 's/^WEB_CMD=.*/WEB_CMD=""/' \
  /etc/rkhunter.conf
sudo rkhunter --update
sudo rkhunter --check --skip-keypress
sudo dpkg --verify 
