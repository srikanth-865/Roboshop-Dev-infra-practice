#!/bin/bash
component=$1  #mongodb , redis ,mysql ...like that
environment=$2 #dev
sudo dnf install ansible -y
sudo mkdir -p /var/log/roboshop
sudo chown ec2-user:ec2-user /var/log/roboshop
sudo chmod -R 755  /var/log/roboshop
touch /var/log/roboshop1/ansible.log

cd /home/ec2-user
git clone https://github.com/srikanth-865/roboshop-ansible-v3.git
cd roboshop-ansible-v3
git pull
ansible-playbook -e component=$component -e env=$environment roboshop.yaml

#as we pass this component values inside main.tf file for every componenet

