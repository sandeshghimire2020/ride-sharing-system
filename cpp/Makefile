# Makefile for Ride Sharing System

# Compiler settings
CXX = g++
CXXFLAGS = -std=c++14 -Wall -Wextra -O2
TARGET = ride_sharing_system

# Source files
SOURCES = main.cpp
HEADERS = Ride.h Driver.h Rider.h

# Default target
all: $(TARGET)

# Build the executable
$(TARGET): $(SOURCES) $(HEADERS)
	@echo "🔨 Compiling Ride Sharing System..."
	$(CXX) $(CXXFLAGS) $(SOURCES) -o $(TARGET)
	@echo "✓ Compilation successful!"
	@echo "✓ Run with: ./$(TARGET)"

# Run the program
run: $(TARGET)
	@echo "Running Ride Sharing System..."
	@echo ""
	./$(TARGET)

# Clean build artifacts
clean:
	@echo "🧹 Cleaning build artifacts..."
	rm -f $(TARGET)
	@echo "✓ Clean complete!"

# Rebuild from scratch
rebuild: clean all

# Debug build
debug: CXXFLAGS += -g -DDEBUG
debug: clean $(TARGET)
	@echo "✓ Debug build complete!"

# Help target
help:
	@echo "Ride Sharing System - Makefile Commands"
	@echo "========================================"
	@echo "make          - Compile the program"
	@echo "make run      - Compile and run the program"
	@echo "make clean    - Remove build artifacts"
	@echo "make rebuild  - Clean and recompile"
	@echo "make debug    - Build with debug symbols"
	@echo "make help     - Display this help message"

.PHONY: all run clean rebuild debug help
