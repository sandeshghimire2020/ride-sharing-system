#ifndef RIDER_H
#define RIDER_H

#include <string>
#include <vector>
#include <memory>
#include <iostream>
#include <iomanip>
#include <sstream>
#include "Ride.h"

class Rider {
private:
    std::string riderID;
    std::string name;
    std::string paymentMethod;
    std::vector<std::shared_ptr<Ride>> requestedRides;
    double totalSpent;

public:
    Rider(const std::string& id, const std::string& riderName,
          const std::string& payment = "Credit Card")
        : riderID(id), name(riderName), paymentMethod(payment), totalSpent(0.0) {}
    
    std::string getRiderID() const { return riderID; }
    std::string getName() const { return name; }
    std::string getPaymentMethod() const { return paymentMethod; }
    double getTotalSpent() const { return totalSpent; }
    int getTotalRides() const { return requestedRides.size(); }
    
    std::vector<std::shared_ptr<Ride>> getRequestedRides() const {
        return requestedRides;
    }
    
    void setPaymentMethod(const std::string& method) {
        paymentMethod = method;
    }
    
    void requestRide(std::shared_ptr<Ride> ride) {
        requestedRides.push_back(ride);
        totalSpent += ride->fare();
        std::cout << std::fixed << std::setprecision(2);
        std::cout << "Ride " << ride->getRideID() << " requested by " << name << "\n";
        std::cout << "  Estimated fare: $" << ride->fare() << "\n";
    }
    
    bool cancelRide(const std::string& rideID) {
        for (auto& ride : requestedRides) {
            if (ride->getRideID() == rideID && ride->getStatus() == "Pending") {
                ride->setStatus("Cancelled");
                totalSpent -= ride->fare();
                std::cout << "Ride " << rideID << " has been cancelled\n";
                return true;
            }
        }
        std::cout << "Could not cancel ride " << rideID 
                  << " (not found or already completed)\n";
        return false;
    }
    
    int getCompletedRidesCount() const {
        int count = 0;
        for (const auto& ride : requestedRides) {
            if (ride->getStatus() == "Completed") {
                count++;
            }
        }
        return count;
    }
    
    std::string getRiderInfo() const {
        std::ostringstream oss;
        oss << std::fixed << std::setprecision(2);
        
        int completedRides = getCompletedRidesCount();
        double avgFare = (completedRides > 0) ? totalSpent / completedRides : 0.0;
        
        oss << "\n" << std::string(50, '=') << "\n";
        oss << "RIDER PROFILE\n";
        oss << std::string(50, '=') << "\n";
        oss << "Rider ID: " << riderID << "\n";
        oss << "Name: " << name << "\n";
        oss << "Payment Method: " << paymentMethod << "\n";
        oss << "Total Rides Requested: " << requestedRides.size() << "\n";
        oss << "Completed Rides: " << completedRides << "\n";
        oss << "Total Spent: $" << totalSpent << "\n";
        oss << "Average Fare: $" << avgFare << "\n";
        oss << std::string(50, '=');
        
        return oss.str();
    }
    
    std::string viewRides() const {
        if (requestedRides.empty()) {
            return "No rides requested yet.";
        }
        
        std::ostringstream oss;
        oss << std::fixed << std::setprecision(2);
        oss << "\nRide History for " << name << ":\n";
        oss << std::string(60, '=') << "\n";
        
        for (size_t i = 0; i < requestedRides.size(); ++i) {
            const auto& ride = requestedRides[i];
            oss << "\n" << (i + 1) << ". " << ride->getRideID() 
                << " - " << ride->getStatus() << "\n";
            oss << "   " << ride->getPickupLocation() << " → " 
                << ride->getDropoffLocation() << "\n";
            oss << "   Distance: " << ride->getDistance() << " mi | Fare: $" 
                << ride->fare() << "\n";
        }
        
        return oss.str();
    }
};

#endif
