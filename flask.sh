#!/bin/bash

# Stop if any command fails
set -e

echo "Updating system..."
sudo apt update -y

echo "Installing Python and required packages..."
sudo apt install -y python3 python3-pip python3-venv

echo "Creating virtual environment..."
python3 -m venv venv

echo "Activating virtual environment..."
source venv/bin/activate

echo "Upgrading pip..."
pip install --upgrade pip

echo "Installing project dependencies..."

# Install dependencies from requirements.txt
if [ -f "requirements.txt" ]; then
    pip install -r requirements.txt
else
    echo "requirements.txt not found."
    echo "Installing Flask..."
    pip install flask
fi

echo "Setup completed successfully!"

echo ""
echo "Virtual environment: venv"
echo "To activate it:"
echo "source venv/bin/activate"
