
echo "🔨 Compiling Ride Sharing System..."
echo "=================================="

# Compiler and flags
CXX=g++
CXXFLAGS="-std=c++14 -Wall -Wextra -O2"
OUTPUT="ride_sharing_system"

# Compile the program
echo "Compiling main.cpp..."
$CXX $CXXFLAGS main.cpp -o $OUTPUT

# Check if compilation was successful
if [ $? -eq 0 ]; then
    echo ""
    echo "✓ Compilation successful!"
    echo "✓ Executable created: ./$OUTPUT"
    echo ""
    echo "To run the program:"
    echo "  ./$OUTPUT"
    echo ""
else
    echo ""
    echo "✗ Compilation failed!"
    exit 1
fi
