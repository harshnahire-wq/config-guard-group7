# CONFIG GUARD
## Linux Configuration Monitoring and Automatic Recovery System

**Project:** Config Guard  
**Team:** Group 7  
**Platform:** AWS EC2 Ubuntu Linux

## 1. Project Overview

Config Guard is a Linux-based monitoring and recovery
system designed to detect Nginx configuration failures
and automatically restore a known-good configuration.

The project reduces manual troubleshooting and helps
maintain web service availability.

## 2. Project Architecture

The system uses two AWS EC2 instances:

### App VM
- Hosts the Nginx web server
- Runs configuration health checks
- Detects configuration failures
- Performs automatic configuration repair
- Maintains configuration backups
- Runs scheduled monitoring

### Helper VM
- Hosts a Python HTTP API
- Provides a health-check endpoint
- Communicates with the App VM over a private network

## 3. Technologies Used

- AWS EC2
- Ubuntu Linux
- Nginx
- Python 3
- Bash scripting
- Cron
- Git and GitHub

## 4. Project Files

- `app.py`: Python Helper API
- `bin/check.sh`: System health monitoring
- `bin/repair.sh`: Nginx configuration repair
- `bin/auto-monitor.sh`: Scheduled monitoring and recovery
- `bin/test-rollback.sh`: Temporary-file rollback test

## 5. Working Process

1. Cron starts the monitoring script every minute.
2. The health-check script validates Nginx.
3. It checks the web server and Helper API.
4. If Nginx configuration validation fails, repair begins.
5. The current configuration is backed up.
6. A known-good configuration is restored.
7. Nginx configuration is validated again.
8. The web server configuration is reloaded.
9. Monitoring confirms whether the system recovered.

## 6. Testing Results

The following tests were successfully demonstrated:

- Nginx configuration failure detection
- Automatic monitoring
- Configuration backup creation
- Automatic restoration of a known-good configuration
- Nginx configuration validation
- Website availability
- Helper VM communication
- Successful system recovery

A separate temporary-file rollback test was also
performed. The live repair-script failed-repair
rollback path remains to be verified.

## 7. Limitations

- Automatic repair currently targets the default
  Nginx site configuration.
- Helper VM connectivity failures are detected,
  but not automatically repaired.
- The Helper API reports its own health.
- The project does not provide comprehensive
  production-grade monitoring or disaster recovery.

## 8. Conclusion

Config Guard demonstrates how Linux automation,
health monitoring, configuration backups, and
safe recovery techniques can help improve
system reliability.

Developed by Group 7.# config-guard-group7
