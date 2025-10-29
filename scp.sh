#sudo service ssh start

set -u

if [ "$#" -ne 3 ]; then
    echo "Please provide source file, username and ip address"
    exit 1
fi

SOURCE_FILE=$1
USERNAME=$2
IP_ADDRESS=$3

if [ ! -f "$SOURCE_FILE" ]; then
    echo "Source file '$SOURCE_FILE' is not found!"
    exit 2
fi

echo "Copying $SOURCE_FILE to $USERNAME@$IP_ADDRESS:~/ with scp"
scp "$SOURCE_FILE" "${USERNAME}@${IP_ADDRESS}:~/"

if [ "$?" -eq 0 ]; then
    echo "File has been copied"
else
    echo "Failed to copy the file with scp"
fi