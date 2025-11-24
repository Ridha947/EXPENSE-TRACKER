#!/bin/bash

echo "========================================"
echo "  SULTHAN FF Billing App - Server"
echo "========================================"
echo ""
echo "Starting local web server..."
echo ""

# Check if Python 3 is available
if command -v python3 &> /dev/null; then
    echo "Python 3 found! Starting server on port 8000..."
    echo ""
    echo "Your app will be available at:"
    echo ""
    
    # Get IP address
    IP=$(ifconfig | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | head -n 1)
    if [ -z "$IP" ]; then
        IP=$(ip addr show | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | cut -d/ -f1 | head -n 1)
    fi
    
    if [ ! -z "$IP" ]; then
        echo "  http://$IP:8000"
    else
        echo "  http://localhost:8000"
        echo "  (Find your IP address with: ifconfig or ip addr)"
    fi
    
    echo ""
    echo "Press Ctrl+C to stop the server"
    echo ""
    echo "========================================"
    echo ""
    python3 -m http.server 8000
    
elif command -v python &> /dev/null; then
    echo "Python found! Starting server on port 8000..."
    echo ""
    echo "Your app will be available at:"
    echo ""
    
    # Get IP address
    IP=$(ifconfig | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | head -n 1)
    if [ -z "$IP" ]; then
        IP=$(ip addr show | grep "inet " | grep -v 127.0.0.1 | awk '{print $2}' | cut -d/ -f1 | head -n 1)
    fi
    
    if [ ! -z "$IP" ]; then
        echo "  http://$IP:8000"
    else
        echo "  http://localhost:8000"
        echo "  (Find your IP address with: ifconfig or ip addr)"
    fi
    
    echo ""
    echo "Press Ctrl+C to stop the server"
    echo ""
    echo "========================================"
    echo ""
    python -m SimpleHTTPServer 8000
else
    echo "Python not found!"
    echo ""
    echo "Please install Python from https://www.python.org/"
    echo "Or use one of the other methods in MOBILE_ACCESS_GUIDE.md"
    echo ""
    read -p "Press Enter to exit..."
fi

