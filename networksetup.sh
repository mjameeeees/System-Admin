#!/bin/bash

sudo cp /etc/apt/sources.list /etc/apt/sources.list.backup
echo "Backup created at /etc/apt/sources.list.backup"

sudo sed -i 's|http://archive.ubuntu.com/ubuntu/|http://old-releases.ubuntu.com/ubuntu/|g' /etc/apt/sources.list

if [ $? -ne 0 ]; then
    echo "Error: failed changing api"
else
    echo "Sources updated to old-releases"
fi

if sudo apt update; then
    echo "Package update successful"
else
    echo "Error updating packages"
fi

if sudo apt install -y net-tools; then
    echo "net-tools installed"
else
    echo "Error installing net-tools"
fi

echo "System process completed!"
