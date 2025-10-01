#!/bin/bash 


log_file="/var/log/server_log.log"
error_file="/var/log/error.log"

case $1 in
	"cpu")
		/usr/bin/awk -F, '{print "ID:"$1,$2}' $log_file | tail -n 10
	;;
	"mem")
		/usr/bin/awk -F, '{print "ID:"$1,$3}' $log_file | tail -n 10
	;;
	"disk")
		 /usr/bin/awk -F, '{print "ID:"$1,$4}' $log_file | tail -n 10
	;;
	*)
	echo "Usage is: sudo ./query.sh cpu|mem|disk"
	exit 1
		 
esac	


