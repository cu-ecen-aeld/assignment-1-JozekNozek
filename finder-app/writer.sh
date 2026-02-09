#!/bin/sh

if [ -z "$1" ]; then
    echo "File PATH missing!"
    exit 1
fi

writefile="$1"

if [ -z "$2" ]; then
    echo "Write string missing!"
    exit 1
fi

writestr="$2"

# Create parent directory if needed
dirname_result=0
dirname "$(echo "$writefile" | sed 's|/[^/]*$||')" >/dev/null 2>&1 || dirname_result=$?
if [ $dirname_result -ne 0 ] || [ ! -d "$(dirname "$writefile")" ]; then
    mkdir -p "$(dirname "$writefile")" || {
        echo "Error: Cannot create directory for $writefile"
        exit 1
    }
fi

# Write file
echo "$writestr" > "$writefile" || {
    echo "Error: Failed to write $writefile"
    exit 1
}

if [ ! -f "$writefile" ]; then
    echo "Error: File $writefile not created"
    exit 1
fi

echo "File created successfully"
