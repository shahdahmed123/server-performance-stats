# Server Performance Stats

A simple Bash script that analyzes basic Linux server performance statistics.

This project is part of the Roadmap.sh DevOps projects.

## Features

- Displays system information
  - Hostname
  - Kernel version
  - System uptime
- Shows total CPU usage
- Shows total memory usage
- Shows total disk usage
- Lists the top 5 CPU-consuming processes
- Lists the top 5 memory-consuming processes

## Requirements

- Linux
- Bash

No additional packages are required.

## How to Run

Clone the repository:

```bash
https://github.com/shahdahmed123/server-performance-stats.git
```

Go to the project directory:

```bash
cd server-performance-stats
```

Make the script executable:

```bash
chmod +x server-stats.sh
```

Run the script:

```bash
./server-stats.sh
```

## Example Output

```text
=======================================
      SERVER PERFORMANCE STATS
=======================================

Hostname : localhost
Kernel   : 5.14.0
Uptime   : up 2 hours

CPU Usage : 6.5%

Memory Usage
Total Memory : 3622 MB
Used Memory  : 1274 MB
Free Memory  : 1951 MB

Disk Usage
Total Disk : 35G
Used Disk  : 4.9G
Free Disk  : 30G

Top 5 Processes by CPU Usage
PID COMMAND %CPU
...

Top 5 Processes by Memory Usage
PID COMMAND %MEM
...
```

## Commands Used

- `top`
- `free`
- `df`
- `ps`
- `awk`
- `hostname`
- `uname`
- `uptime`

## Project URL

Roadmap.sh Project:
https://roadmap.sh/projects/server-stats

GitHub Repository:
https://github.com/shahdahmed123/server-performance-stats

