#include <iostream>
#include <vector>
#include <memory>
#include <iomanip>
#include <ctime>
#include "Ride.h"
#include "Driver.h"
#include "Rider.h"

using namespace std;

void printSection(const string& title) {
    cout << "\n" << string(70, '=') << "\n";
    cout << string((70 - title.length()) / 2, ' ') << title << "\n";
    cout << string(70, '=') << "\n\n";
}

vector<shared_ptr<Ride>> demonstratePolymorphism() {
    printSection("POLYMORPHISM DEMONSTRATION");
    
    vector<shared_ptr<Ride>> rides;
    rides.push_back(make_shared<StandardRide>("R1", "Downtown", "Airport", 15.5));
    rides.push_back(make_shared<PremiumRide>("R2", "Hotel Plaza", "Business District", 8.2));
    rides.push_back(make_shared<EconomyRide>("R3", "Train Station", "University", 5.0));
    
    vector<string> stops1 = {"Gas Station", "Restaurant"};
    rides.push_back(make_shared<StandardRide>("R4", "Mall", "Hospital", stops1, 5.5));
    
    vector<string> stops2 = {"Conference Center", "Hotel"};
    rides.push_back(make_shared<PremiumRide>("R5", "Airport", "Luxury Resort", stops2, 28.0, "Executive SUV"));
    
    auto sharedRide = make_shared<SharedRide>("R6", "University", "Stadium", 7.0);
    sharedRide->addSharedRider("Alice");
    sharedRide->addSharedRider("Bob");
    sharedRide->addSharedRider("Charlie");
    rides.push_back(sharedRide);
    
    cout << "Processing various ride types polymorphically:\n\n";
    
    double totalDistance = 0.0;
    double totalFare = 0.0;
    
    cout << fixed << setprecision(2);
    
    for (const auto& ride : rides) {
        cout << left << setw(15) << ride->getRideType() << " - " << ride->getRideID();
        if (ride->hasMultipleStops()) {
            cout << " [🚿" << ride->getMultiStops().size() << " stops]";
        }
        cout << "\n";
        cout << "  Route: " << ride->getPickupLocation() << " → " 
             << ride->getDropoffLocation() << "\n";
        cout << "  Distance: " << ride->getDistance() << " mi | Fare: $" 
             << ride->fare() << "\n\n";
        
        totalDistance += ride->getDistance();
        totalFare += ride->fare();
    }
    
    cout << string(60, '-') << "\n";
    cout << "Total Distance: " << totalDistance << " miles\n";
    cout << "Total Fare: $" << totalFare << "\n";
    
    return rides;
}

void demonstrateEncapsulation(vector<shared_ptr<Ride>>& rides, 
                              Driver& driver1, Driver& driver2,
                              Rider& rider1, Rider& rider2) {
    printSection("ENCAPSULATION DEMONSTRATION");
    
    cout << "Created Drivers:\n\n";
    cout << "Driver(Name: " << driver1.getName() << ", Rating: " 
         << driver1.getRating() << "★)\n";
    cout << "Driver(Name: " << driver2.getName() << ", Rating: " 
         << driver2.getRating() << "★)\n\n";
    
    cout << "Created Riders:\n\n";
    cout << "Rider(Name: " << rider1.getName() << ", Total Rides: " 
         << rider1.getTotalRides() << ")\n";
    cout << "Rider(Name: " << rider2.getName() << ", Total Rides: " 
         << rider2.getTotalRides() << ")\n\n";
    
    cout << "📱 Riders requesting rides:\n\n";
    rider1.requestRide(rides[0]);
    rider1.requestRide(rides[2]);
    rider2.requestRide(rides[1]);
    rider2.requestRide(rides[4]);
    
    cout << "\nShared ride demonstration (Ride splitting):\n";
    auto sharedRide = dynamic_pointer_cast<SharedRide>(rides[5]);
    if (sharedRide) {
        cout << "  Total fare: $" << fixed << setprecision(2) << sharedRide->fare() << "\n";
        cout << "  Fare per rider: $" << sharedRide->farePerRider() << "\n";
        cout << "  Riders: " << sharedRide->getRiderCount() << "/4 seats filled\n";
    }
    
    cout << "\nDrivers completing rides:\n\n";
    driver1.setStatus("On Trip");
    driver1.addRide(rides[0]);
    driver1.addRide(rides[2]);
    driver1.addRide(rides[3]);
    driver1.setStatus("Available");
    
    driver2.setStatus("On Trip");
    driver2.addRide(rides[1]);
    driver2.addRide(rides[4]);
    driver2.addRide(rides[5]);
    driver2.setStatus("Available");
}

void demonstrateInheritance() {
    printSection("INHERITANCE DEMONSTRATION");
    
    cout << "Detailed Ride Information (showing inherited and overridden methods):\n\n";
    
    vector<shared_ptr<Ride>> rides;
    rides.push_back(make_shared<StandardRide>("R100", "City Center", "Suburbs", 12.0));
    rides.push_back(make_shared<PremiumRide>("R101", "Executive Tower", 
                                             "Private Airport", 20.0, "Mercedes S-Class"));
    rides.push_back(make_shared<EconomyRide>("R102", "Bus Station", "Local Market", 3.5));
    
    time_t futureTime = time(nullptr) + 7200;
    auto scheduledRide = make_shared<StandardRide>("R103", "Home", "Office", 10.0);
    scheduledRide->scheduleRide(futureTime);
    rides.push_back(scheduledRide);
    
    for (const auto& ride : rides) {
        cout << ride->rideDetails() << "\n\n";
        cout << string(60, '-') << "\n\n";
    }
}

void displaySummary(const Driver& driver1, const Driver& driver2,
                   const Rider& rider1, const Rider& rider2) {
    printSection("SYSTEM SUMMARY");
    
    cout << driver1.getDriverInfo() << "\n";
    cout << driver1.listRides() << "\n";
    cout << driver1.getEarningsAnalytics() << "\n\n";
    
    cout << driver2.getDriverInfo() << "\n";
    cout << driver2.listRides() << "\n";
    cout << driver2.getEarningsAnalytics() << "\n\n";
    
    cout << rider1.getRiderInfo() << "\n";
    cout << rider1.viewRides() << "\n";
    
    cout << rider2.getRiderInfo() << "\n";
    cout << rider2.viewRides() << "\n";
}

int main() {
    cout << "\n" << string(70, '=') << "\n";
    cout << "RIDE SHARING SYSTEM - OOP DEMONSTRATION\n";
    cout << string(70, '=') << "\n";
    cout << "\nDemonstrating Object-Oriented Programming Principles:\n";
    cout << "  • Encapsulation: Private attributes with controlled access\n";
    cout << "  • Inheritance: Base Ride class with specialized subclasses\n";
    cout << "  • Polymorphism: Overridden fare() method across ride types\n";
    cout << "\nAdvanced Features:\n";
    cout << "  ✓ Multi-Stop Rides: Add waypoints to your journey\n";
    cout << "  ✓ Ride Scheduling: Schedule rides for future times\n";
    cout << "  ✓ Ride Splitting: Share rides and split costs\n";
    cout << "  ✓ Driver Earnings Analytics: Detailed performance insights\n";
    
    Driver driver1("D001", "Sarah Johnson", 4.8);
    Driver driver2("D002", "Michael Chen", 4.9);
    Rider rider1("U001", "Emily Williams", "Credit Card");
    Rider rider2("U002", "David Brown", "Digital Wallet");
    
    auto rides = demonstratePolymorphism();
    demonstrateEncapsulation(rides, driver1, driver2, rider1, rider2);
    demonstrateInheritance();
    displaySummary(driver1, driver2, rider1, rider2);
    
    printSection("PROGRAM COMPLETED");
    cout << "All OOP principles successfully demonstrated! \n";
    cout << "Advanced features showcased: Multi-stops, Scheduling, Ride Splitting, Earnings Analytics\n\n";
    
    return 0;
}
