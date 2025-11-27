#! /bin/bash

#system Identity
echo "=========SYSTEM IDENTITY========="

echo "current user:   $(whoami)"                               # $whoami prints current user

echo "Host name:       $(hostname)"                             # $host name prints the host/computer name

echo "date/time:      $(date)"                                 # $date prints the date and time 


# uptime

echo "=========UPTIME=================="

echo "Up_time:        $(uptime -p)"                             # $uptime prints the time the pc has been on



#Memory Usage 

echo "=========MEMORY USAGE============="

                                                          
MEMORY_TOTAL=$(free -m | awk '/Mem:/ {print $2}')           # $2 prints the total memory
MEMORY_USED=$(free -m | awk '/Mem:/ {print $3}')            # awk mem extract the needed memory information
MEMORY_FREE=$(free -m | awk '/Mem:/ {print $4}')            # free -m allows user to check RAM info

echo "Total: $MEMORY_TOTAL "
echo "Used:  $MEMORY_USED "
echo "Free:  $MEMORY_FREE"

# Disk Usage
echo "==========DISK USAGE================"

DISK_TOTAL=$(df -h / | awk 'NR==2 {print $2}')          #df disk file 
DISK_USED=$(df -h / | awk 'NR==2 {print $3}')           # h readable by human
DISK_FREE=$(df -h / | awk 'NR==2 {print $4}')        #print $1 not used because it identifies the system

echo "Total: $DISK_TOTAL"
echo  "Used: $DISK_USED "
echo "Free: $DISK_FREE"

#Running processes
echo "============total running processes======"
TOTAL_PROCESS=$(ps aux |wc -l)
echo "Running process: $TOTAL_PROCESS"
TOP_5_MEN_CON_PROC=$(ps aux |sort -nrk 4|head -6)     #head -6 displays only the top 5 processes
echo "top 5 memory consuming processes: $TOP_5_MEN_CON_PROC"