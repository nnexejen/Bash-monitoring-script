#!/usr/bin/bash

LOG_FILE="/var/log/monitoring.log"
PROCESS_NAME="test"
MONITOR_URL="https://test.com/monitoring/test/api"
PID_FILE="/var/lib/monitor-test.pid"  

PGREP="/usr/bin/pgrep"
CURL="/usr/bin/curl"
DATE="/usr/bin/date"
HEAD="/usr/bin/head"
CAT="/usr/bin/cat"
ECHO="/usr/bin/echo"
MKDIR="/usr/bin/mkdir"
TOUCH="/usr/bin/touch"

log_message() {
    "$ECHO" "$($DATE '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE" 
}

"$TOUCH" "$LOG_FILE" 
chmod 644 "$LOG_FILE"
"$MKDIR" -p /var/lib/monitor-test 2>/dev/null || true 

CURRENT_PID=$("$PGREP" -f "^$PROCESS_NAME " | "$HEAD" -n1) # текущий PID

if [ -f "$PID_FILE" ]; then
    PREV_PID=$("$CAT" "$PID_FILE") # предыдущий PID
else
    PREV_PID=""
fi

if [ -n "$CURRENT_PID" ]; then
    "$ECHO" "$CURRENT_PID" > "$PID_FILE"

    if [ -n "$PREV_PID" ] && [ "$CURRENT_PID" != "$PREV_PID" ]; then
        log_message "Process '$PROCESS_NAME' was restarted (old PID: $PREV_PID, new PID: $CURRENT_PID)" # пишем в лог о смене PID
    fi

    if "$CURL" -sSf --max-time 10 "$MONITOR_URL" > /dev/null 2>&1; then
        :
    else
        log_message "Failed to reach monitoring server: $MONITOR_URL" # пишем в лог об обшибке подключения
    fi
fi