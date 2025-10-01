# Server Monitoring & Log Query Tool

## Project Goal
This project is a lightweight server monitoring system built entirely with Bash, Linux utilities, and PostgreSQL.  
The goal was to simulate a real-world Support Ops / DevOps workflow where engineers often need to monitor server health using only terminal access.

The tool:
- Collects CPU, memory, disk usage, and error counts at regular intervals.
- Logs data in both human-readable logs (`/var/log/server_metrics.log`) and CSV format (`/var/log/server_metrics.csv`).
- Provides a query CLI tool (`query.sh`) to filter logs for CPU, memory, disk, or errors.
- Supports SQL integration: logs can be inserted into a PostgreSQL database for deeper queries and analysis.

---

## Takeaways
Through building this project, I gained hands-on experience with:
- Linux fundamentals (process management, system monitoring, cron jobs).
- Bash scripting for automation and log parsing.
- Vim usage for editing and debugging directly on servers.
- SQL (PostgreSQL) for creating schemas, inserting data, and running analytical queries.
- Git & GitHub for version control and project documentation.
- Best practices for separating runtime data (`/var/log`) from source code (`~/monitoring-project`).

---

## Scripts
- `monitoring.sh` → Collects CPU, MEM, DISK, ERRORS and logs them.
- `query.sh` → CLI tool for filtering logs (`cpu`, `mem`, `disk`).
- `csv_metrics.sh` → Outputs logs in machine-friendly CSV format (for DB imports).

---

## Example Log
2025-09-16 23:15:42, CPU: 7.5%, MEM: 62.34%, DISK: 73%

## CSV
2025-09-16 23:15:42,7.5,62.34,73,myserver

## Useful Queries

SELECT AVG(cpu_usage) 
FROM server_metrics 
WHERE timestamp > NOW() - INTERVAL '1 day'; (avg CPU activity last 24H)

SELECT timestamp, cpu_usage 
FROM server_metrics 
WHERE cpu_usage > 80 
ORDER BY timestamp DESC 
LIMIT 20; (Detect high CPU spikes >80%)

SELECT date_trunc('hour', timestamp) AS hour, 
       AVG(cpu_usage) AS avg_cpu
FROM server_metrics
WHERE timestamp > NOW() - INTERVAL '1 day'
GROUP BY hour
ORDER BY hour; (Hourly CPU avg)


## FUNCTION

- ./monitoring.sh 

-./query.sh cpu
 ./query.sh mem
 ./query.sh disk
 ./query.sh errors


- automate collection using crontab : */time * * * * /home/ubuntu/monitoring-project/monitoring.sh

## SCHEMA TABLE

Table schema is provided in the schema.sql file
