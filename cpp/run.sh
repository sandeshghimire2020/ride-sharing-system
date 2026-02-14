#!/bin/bash

# Ride Sharing System - Run Script
# Compiles and executes the program

echo "🚗 Ride Sharing System"
echo "====================="
echo ""

# Check if executable exists
if [ -f "./ride_sharing_system" ]; then
    echo "Running existing executable..."
    echo ""
    ./ride_sharing_system
else
    echo "Executable not found. Compiling first..."
    echo ""
    
    # Run compilation script
    if [ -f "./compile.sh" ]; then
        bash compile.sh
        
        # Run if compilation succeeded
        if [ -f "./ride_sharing_system" ]; then
            echo ""
            echo "Running the program..."
            echo ""
            ./ride_sharing_system
        fi
    else
        echo "Error: compile.sh not found!"
        exit 1
    fi
fi
