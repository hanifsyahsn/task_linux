set -u

if [ "$#" -ne 3 ]; then
    echo "Please provide source file, username and ip address"
    exit 1
fi

SOURCE_FILE=$1
USERNAME=$2
IP_ADDRESS=$3

if [ ! -f "$SOURCE_FILE" ]; then
    echo "Error: File '$SOURCE_FILE' not found!"
    exit 2
fi

echo "Synching $SOURCE_FILE to $USERNAME@$IP_ADDRESS:~/ using rsync"
rsync -avz "$SOURCE_FILE" "${USERNAME}@${IP_ADDRESS}:~/"

if [ "$?" -eq 0 ]; then
    echo "File has been synchronized"
else
    echo "Failed to sync the file with rsync"
fi