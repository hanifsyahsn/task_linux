# jika ada var tidak di set kita exit
set -u

# expect 2 parameters, if not we exit
if [ "$#" -ne 2 ]; then
  echo "Please provide the directory and extension"
  exit 2
fi

DIR="$1"
EXT="$2"

# expect a directory
if [ ! -d "$DIR" ]; then
  echo "Directory '$DIR' is missing"
  exit 1
fi

echo "Finding files with *.$EXT format inside $DIR"
# find inside dir, only for files, any names match the extension
find "$DIR" -type f -name "*.${EXT}" -print