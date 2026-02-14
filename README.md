# Ride Sharing System

Object-Oriented Programming demonstration in **C++** and **Smalltalk**.

## Features

- Multiple ride types: Standard, Premium, Economy, Shared
- Driver and rider management
- Polymorphic fare calculations
- Demonstrates: Encapsulation, Inheritance, Polymorphism

### Extra Features (Beyond Requirements)

1. **Multi-Stop Rides** - Add waypoints with automatic fare adjustment ($1.50 per stop)
2. **Ride Scheduling** - Schedule rides for future times with status tracking
3. **Ride Splitting** - SharedRide class with fare splitting across up to 4 riders
4. **Driver Analytics** - Earnings by ride type, peak hours, performance stats

## Requirements

**C++:** Compiler with C++14 support (g++/clang++)  
**Smalltalk:** Pharo Smalltalk (recommended)

## Build & Run

### C++
```bash
cd cpp
make run
```

### Smalltalk (Pharo)
```bash
# Install Pharo (if not already installed)
curl -L https://get.pharo.org/64/stable | bash
curl -L https://get.pharo.org/64/vm130 | bash

# Launch Pharo
./pharo-ui Pharo.image

# In Pharo:
# 1. Open Transcript (Browse → Transcript or Ctrl+O, Ctrl+T)
# 2. Open Playground (Browse → Playground or Ctrl+O, Ctrl+W)
# 3. Copy contents of smalltalk/demo.st into Playground
# 4. Select All (Cmd+A) and Do It (Cmd+D)
# 5. View output in Transcript window
```

## OOP Principles Demonstrated

**Encapsulation:** Private attributes with controlled access via getters/setters  
**Inheritance:** Base `Ride` class extended by StandardRide, PremiumRide, EconomyRide, SharedRide  
**Polymorphism:** Virtual `fare()` method with different implementations per ride type


---


Discloser
Some portions of this project were created with help from GitHub Copilot (AI-assisted code suggestions).