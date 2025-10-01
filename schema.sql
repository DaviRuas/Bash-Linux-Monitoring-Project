-- Schema for server monitoring metrics

CREATE TABLE server_metrics (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP NOT NULL,
    cpu_usage REAL,
    mem_usage REAL,
    disk_usage REAL,
    hostname TEXT
);

-- Optional indexes for performance
CREATE INDEX idx_metrics_timestamp ON server_metrics (timestamp);
CREATE INDEX idx_metrics_hostname ON server_metrics (hostname);

