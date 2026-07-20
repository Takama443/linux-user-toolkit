#! /bin/bash
# Linux User Toolkit - Network Admin Health Check
# Author: Molise Takama
# Description: Quick Audit of network ,open ports and active connections. After you run the script the file net_check_report_$DATE.txt will be created which contains information about your network health
# Usage Guide: sudo ./net_check.sh

DATE=$(date +%Y-%m-%d_%H:%M)
REPORT="net_check_report_$DATE.txt"

if [ $EUID -ne 0 ]; then
echo "Please run the script as root (sudo)"
exit 1
fi

echo " NETWORK ADMIN HEALTH REPORT - $DATE" >$REPORT
echo " - - - - - - - - - - - - - - - - - - - " >> $REPORT
echo "">> $REPORT

# 1. Hostname and IP address
echo "Host info">> $REPORT
hostname >> $REPORT
ip -4 addr show | grep -oP '(?<=inet\s)\d+(\.\d+){3}'>> $REPORT
echo "" $REPORT

# 2. Listening ports - security critical
echo " Listening ports">> $REPORT
ss -tulnp >> $REPORT
echo "" >> $REPORT

# 3. Active connections
echo " Established connections" >> $REPORT
ss -t state established 
echo "">> $REPORT

# 4. Top 5 processes using network
echo " Top Network processes" >> $REPORT
echo "" >>$REPORT

# 5. Failed SSH login attempts

echo " Failed SSH login last 24hrs" >> $REPORT
grep "Failed password" /var/log/auth.log | grep "$(date '+%b %d')" | wc -l >> $REPORT
echo "" >>$REPORT

echo "Report saved to : $REPORT"
cat $REPORT

exit 0
