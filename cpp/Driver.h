#ifndef DRIVER_H
#define DRIVER_H

#include <string>
#include <vector>
#include <memory>
#include <iostream>
#include <iomanip>
#include <sstream>
#include <map>
#include <ctime>
#include "Ride.h"

class Driver {
private:
    std::string driverID;
    std::string name;
    double rating;
    std::vector<std::shared_ptr<Ride>> assignedRides;
    double totalEarnings;
    std::string status;
    std::map<std::string, double> earningsByRideType;
    std::map<int, double> earningsByHour;
    
    double validateRating(double r) {
        if (r < 0.0 || r > 5.0) {
            std::cerr << "Oh no!! Rating must be between 0.0 and 5.0. \n";
            return 5.0;
        }
        return r;
    }

public:
    Driver(const std::string& id, const std::string& driverName, double initialRating = 5.0)
        : driverID(id), name(driverName), rating(validateRating(initialRating)),
          totalEarnings(0.0), status("Available") {}
    
    std::string getDriverID() const { return driverID; }
    std::string getName() const { return name; }
    double getRating() const { return rating; }
    double getTotalEarnings() const { return totalEarnings; }
    std::string getStatus() const { return status; }
    int getTotalRides() const { return assignedRides.size(); }
    
    std::vector<std::shared_ptr<Ride>> getAssignedRides() const {
        return assignedRides;
    }
    
    void setStatus(const std::string& newStatus) {
        if (newStatus == "Available" || newStatus == "On Trip" || newStatus == "Offline") {
            status = newStatus;
        } else {
            std::cerr << "Invalid status. :P \n";
        }
    }
    
    void updateRating(double newRating) {
        rating = validateRating(newRating);
    }
    
    void addRide(std::shared_ptr<Ride> ride) {
        assignedRides.push_back(ride);
        double rideFare = ride->fare();
        totalEarnings += rideFare;
        ride->setStatus("Completed");
        
        std::string rideType = ride->getRideType();
        earningsByRideType[rideType] += rideFare;
        
        time_t now = std::time(nullptr);
        struct tm* timeinfo = std::localtime(&now);
        int hour = timeinfo->tm_hour;
        earningsByHour[hour] += rideFare;
        
        std::cout << "Ride " << ride->getRideID() << " added to driver " 
                  << name << "'s history\n";
    }
    
    std::string getDriverInfo() const {
        std::ostringstream oss;
        oss << std::fixed << std::setprecision(2);
        
        double avgFare = (assignedRides.size() > 0) ? 
                        totalEarnings / assignedRides.size() : 0.0;
        
        oss << "\n" << std::string(50, '=') << "\n";
        oss << "DRIVER PROFILE\n";
        oss << std::string(50, '=') << "\n";
        oss << "Driver ID: " << driverID << "\n";
        oss << "Name: " << name << "\n";
        oss << "Rating: " << rating << " ★\n";
        oss << "Status: " << status << "\n";
        oss << "Total Rides: " << assignedRides.size() << "\n";
        oss << "Total Earnings: $" << totalEarnings << "\n";
        oss << "Average Fare: $" << avgFare << "\n";
        oss << std::string(50, '=');
        
        return oss.str();
    }
    
    std::string listRides() const {
        if (assignedRides.empty()) {
            return "No rides completed yet.";
        }
        
        std::ostringstream oss;
        oss << std::fixed << std::setprecision(2);
        oss << "\nRides for " << name << ":\n";
        oss << std::string(50, '-') << "\n";
        
        for (size_t i = 0; i < assignedRides.size(); ++i) {
            oss << (i + 1) << ". " << assignedRides[i]->getRideType() 
                << " (ID: " << assignedRides[i]->getRideID() 
                << ", $" << assignedRides[i]->fare() << ")\n";
        }
        
        return oss.str();
    }
    
    std::string getEarningsAnalytics() const {
        if (assignedRides.empty()) {
            return "No earnings data available yet.";
        }
        
        std::ostringstream oss;
        oss << std::fixed << std::setprecision(2);
        
        oss << "\n" << std::string(60, '=') << "\n";
        oss << "EARNINGS ANALYTICS FOR " << name << "\n";
        oss << std::string(60, '=') << "\n\n";
        
        oss << "Earnings by Ride Type:\n";
        for (const auto& entry : earningsByRideType) {
            double percentage = (entry.second / totalEarnings) * 100;
            oss << "  " << std::left << std::setw(20) << entry.first 
                << "$" << std::setw(8) << entry.second 
                << "(" << percentage << "%)\n";
        }
        
        oss << "\nPeak Earning Hours:\n";
        std::vector<std::pair<int, double>> hourlyEarnings(earningsByHour.begin(), earningsByHour.end());
        std::sort(hourlyEarnings.begin(), hourlyEarnings.end(),
                 [](const auto& a, const auto& b) { return a.second > b.second; });
        
        int displayCount = std::min(5, static_cast<int>(hourlyEarnings.size()));
        for (int i = 0; i < displayCount; ++i) {
            int hour = hourlyEarnings[i].first;
            oss << "  " << std::setw(2) << hour << ":00 - " 
                << std::setw(2) << (hour + 1) << ":00  $" 
                << hourlyEarnings[i].second << "\n";
        }
        
        oss << "\nSummary Statistics:\n";
        oss << "  Total Rides: " << assignedRides.size() << "\n";
        oss << "  Total Earnings: $" << totalEarnings << "\n";
        oss << "  Average per Ride: $" << (totalEarnings / assignedRides.size()) << "\n";
        
        auto maxRide = std::max_element(assignedRides.begin(), assignedRides.end(),
            [](const auto& a, const auto& b) { return a->fare() < b->fare(); });
        oss << "  Highest Fare: $" << (*maxRide)->fare() 
            << " (" << (*maxRide)->getRideType() << ")\n";
        
        oss << std::string(60, '=') << "\n";
        
        return oss.str();
    }
};

#endif
