# exit whenever there is unset variable or error
set -eu

LOG_FILE="basic_system.log"

echo "Getting All The New Packages" | tee -a "$LOG_FILE"
sudo apt update >> "$LOG_FILE" 2>&1

echo "Getting The Upgradable" | tee -a "$LOG_FILE"
apt list --upgradable 2>/dev/null | tee -a "$LOG_FILE"

echo "Upgrading (only simulation)" | tee -a "$LOG_FILE"
sudo apt upgrade -s >> "$LOG_FILE" 2>&1

echo "Upgrade Is Done" | tee -a "$LOG_FILE"