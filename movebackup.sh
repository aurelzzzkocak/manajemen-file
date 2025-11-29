#!/bin/bash

BASE="$HOME/Folder_Admin"
INPUT="$(pwd)"

if [ ! -d "$INPUT" ]; then
echo "Folder $INPUT tidak ditemukan"
exit 1
fi

for f in "$INPUT"/*; do

[ -e "$f" ] || continue

name=$(basename "$f")
name_lower=$(echo "$name" | tr 'A-Z' 'a-z')

if [[ $name_lower == *marketing* ]]; then
	div="Marketing"
elif [[ $name_lower == *engineer* || $name_lower == *engineering* ]]; then
	div="Engineering"
elif [[ $name_lower == *hr* ]]; then
	div="HR"
else
	continue
fi

cp "$f" "$BASE/$div/Archives/"
mv "$f" "$BASE/$div/Documents/"

echo "$name -> $div"
done
