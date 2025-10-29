set -eu

if [ "$#" -ne 2 ]; then
    echo "Please provide command and app name"
    exit 2
fi

ACTION=$1
APP_NAME=$2
PID_FILE="service/${APP_NAME}.pid"

case "$ACTION" in
  start)
      # if file exists and if the kill -0 PID ok, it means the service running, use 2>/dev/null to send error to the black holeoh jadi
      if [ -f "service/$APP_NAME.pid" ] && kill -0 "$(cat service/$APP_NAME.pid)" 2>/dev/null; then
          echo "$APP_NAME is already running (PID=$(cat service/$APP_NAME.pid))"
      else
          echo "Starting $APP_NAME"
          # starting app, we throw the app output and the error to the black hole, and we let the py run in background using &
          python -m http.server 8000 >/dev/null 2>/dev/null &
          if [ $? -eq 0 ]; then
              # we write the pid into the file
              echo $! > "service/$APP_NAME.pid"
              echo "$APP_NAME started with PID $(cat service/$APP_NAME.pid)"
          else
              echo "Failed to start $APP_NAME"
          fi
      fi
      ;;
  stop)
    if [ -f "$PID_FILE" ]; then
      echo "Stopping $APP_NAME (PID $(cat "$PID_FILE"))"
      if kill "$(cat "$PID_FILE")" 2>/dev/null; then
          echo "$APP_NAME has been stopped"
      else
          echo "Failed to stop $APP_NAME"
      fi
      rm -f "$PID_FILE"
    else
      echo "$APP_NAME is not running"
    fi
    ;;
  status)
    if [ -f "$PID_FILE" ] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
      echo "$APP_NAME is running (PID $(cat "$PID_FILE"))"
    else
      echo "$APP_NAME is not running"
    fi
    ;;

  *)
    echo "Unknown command"
    exit 1
    ;;
esac
