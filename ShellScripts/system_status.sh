#!/bin/bash
echo "------------------------------"
echo "Status Check at : $(date)"
echo "------------------------------"

echo "----server name-----"
hostname

echo "----Running as User----"
whoami

echo "----uptime and load average----"
uptime

echo "-----memory and swap usage----"
free -h

echo "-----Disk usage of root(/) ---"
df -h /

echo "----size of home folder---"
du -sh /home/devopsuser


echo "----Top 5 Processes of CPU---"
ps aux --sort=-%cpu | head -5


echo "----Top 5 Processes of Memory---"
ps aux --sort=-%mem | head -5

echo "---logged in user----"
who

echo "----Is the cron service running----"
systemctl is-active cron