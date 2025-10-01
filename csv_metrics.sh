#!/bin/bash

CSV="/var/log/server_metrics.csv"
TEMP="/tmp/server_metrics_load.csv"


if [ -s "$CSV" ]
then
	/usr/bin/mv "$CSV" "$TEMP"
	/usr/bin/chown postgres:postgres "$TEMP"
	psql -U monitor -d monitoring -c "\copy server_metrics(timestamp,cpu_usage,mem_usage,disk_usage,hostname) FROM '$TEMP' CSV"
	/usr/bin/rm -f "$TEMP"
fi 

