# exit whenever there is unset variable or error
set -eu

# expect 1 parameter as dir name
if [ "$#" -ne 1 ]; then
    echo "Please provide the directory name"
  exit 2
fi

TARGET_DIR="$1"

# create the dir if it doesnt exist
if [ ! -d "$TARGET_DIR" ]; then
    mkdir -p "$TARGET_DIR"
fi

KEY_FILE="$TARGET_DIR/id_rsa"

# exit if conflict
if [ -f "$KEY_FILE" ]; then
    echo "SSH key exists $KEY_FILE"
    exit 8
fi

# generate ssh with empty passphrase
ssh-keygen -t rsa -b 4096 -f "$KEY_FILE" -N ""

echo "SSH has been generated"
echo "Private key = $KEY_FILE"
echo "Public key = ${KEY_FILE}.pub"
