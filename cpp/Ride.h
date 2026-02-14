#ifndef RIDE_H
#define RIDE_H

#include <string>
#include <ctime>
#include <sstream>
#include <iomanip>
#include <vector>
#include <algorithm>

class Ride {
protected:
    std::string rideID;
    std::string pickupLocation;
    std::string dropoffLocation;
    std::vector<std::string> multiStops;
    double distance;
    time_t timestamp;
    time_t scheduledTime;
    bool isScheduled;
    std::string status;
    
    Ride(const std::string& id, const std::string& pickup, 
         const std::string& dropoff, double dist)
        : rideID(id), pickupLocation(pickup), dropoffLocation(dropoff),
          distance(dist), scheduledTime(0), isScheduled(false), status("Pending") {
        timestamp = std::time(nullptr);
    }
    
    Ride(const std::string& id, const std::string& pickup, 
         const std::string& dropoff, const std::vector<std::string>& stops, double dist)
        : rideID(id), pickupLocation(pickup), dropoffLocation(dropoff),
          multiStops(stops), distance(dist), scheduledTime(0), isScheduled(false), status("Pending") {
        timestamp = std::time(nullptr);
    }

public:
    virtual ~Ride() {}
    
    std::string getRideID() const { return rideID; }
    std::string getPickupLocation() const { return pickupLocation; }
    std::string getDropoffLocation() const { return dropoffLocation; }
    std::vector<std::string> getMultiStops() const { return multiStops; }
    double getDistance() const { return distance; }
    std::string getStatus() const { return status; }
    bool getIsScheduled() const { return isScheduled; }
    time_t getScheduledTime() const { return scheduledTime; }
    
    void addStop(const std::string& stop) {
        multiStops.push_back(stop);
        distance += 2.0;
    }
    
    void scheduleRide(time_t futureTime) {
        if (futureTime > timestamp) {
            scheduledTime = futureTime;
            isScheduled = true;
            status = "Scheduled";
        }
    }
    
    bool hasMultipleStops() const { return !multiStops.empty(); }
    
    void setStatus(const std::string& newStatus) {
        if (newStatus == "Pending" || newStatus == "In Progress" || 
            newStatus == "Completed" || newStatus == "Cancelled") {
            status = newStatus;
        }
    }
    
    virtual double fare() const = 0;
    
    virtual std::string rideDetails() const {
        std::ostringstream oss;
        oss << std::fixed << std::setprecision(2);
        oss << "Ride ID: " << rideID << "\n";
        oss << "Type: " << getRideType() << "\n";
        oss << "From: " << pickupLocation << "\n";
        if (!multiStops.empty()) {
            oss << "Stops: ";
            for (size_t i = 0; i < multiStops.size(); ++i) {
                oss << multiStops[i];
                if (i < multiStops.size() - 1) oss << " → ";
            }
            oss << "\n";
        }
        oss << "To: " << dropoffLocation << "\n";
        oss << "Distance: " << distance << " miles\n";
        oss << "Fare: $" << fare() << "\n";
        oss << "Status: " << status << "\n";
        if (isScheduled) {
            oss << "Scheduled For: " << getFormattedTime(scheduledTime) << "\n";
        }
        oss << "Timestamp: " << getFormattedTime();
        return oss.str();
    }
    
    virtual std::string getRideType() const = 0;
    
    std::string getFormattedTime() const {
        return getFormattedTime(timestamp);
    }
    
    std::string getFormattedTime(time_t t) const {
        char buffer[80];
        struct tm* timeinfo = std::localtime(&t);
        std::strftime(buffer, sizeof(buffer), "%Y-%m-%d %H:%M:%S", timeinfo);
        return std::string(buffer);
    }
    
    double getMultiStopSurcharge() const {
        return multiStops.size() * 1.5;
    }
};

class StandardRide : public Ride {
private:
    static constexpr double BASE_FARE = 2.50;
    static constexpr double RATE_PER_MILE = 1.50;

public:
    StandardRide(const std::string& id, const std::string& pickup,
                 const std::string& dropoff, double dist)
        : Ride(id, pickup, dropoff, dist) {}
    
    StandardRide(const std::string& id, const std::string& pickup,
                 const std::string& dropoff, const std::vector<std::string>& stops, double dist)
        : Ride(id, pickup, dropoff, stops, dist) {}
    
    double fare() const override {
        return BASE_FARE + (distance * RATE_PER_MILE) + getMultiStopSurcharge();
    }
    
    std::string getRideType() const override {
        return "StandardRide";
    }
};

class PremiumRide : public Ride {
private:
    static constexpr double BASE_FARE = 5.00;
    static constexpr double RATE_PER_MILE = 2.50;
    static constexpr double LUXURY_SURCHARGE = 3.00;
    std::string vehicleType;

public:
    PremiumRide(const std::string& id, const std::string& pickup,
                const std::string& dropoff, double dist,
                const std::string& vehicle = "Luxury Sedan")
        : Ride(id, pickup, dropoff, dist), vehicleType(vehicle) {}
    
    PremiumRide(const std::string& id, const std::string& pickup,
                const std::string& dropoff, const std::vector<std::string>& stops,
                double dist, const std::string& vehicle = "Luxury Sedan")
        : Ride(id, pickup, dropoff, stops, dist), vehicleType(vehicle) {}
    
    double fare() const override {
        return BASE_FARE + (distance * RATE_PER_MILE) + LUXURY_SURCHARGE + getMultiStopSurcharge();
    }
    
    std::string getRideType() const override {
        return "PremiumRide";
    }
    
    std::string getVehicleType() const {
        return vehicleType;
    }
    
    std::string rideDetails() const override {
        std::ostringstream oss;
        oss << Ride::rideDetails();
        oss << "\nVehicle Type: " << vehicleType;
        return oss.str();
    }
};

class EconomyRide : public Ride {
private:
    static constexpr double BASE_FARE = 1.50;
    static constexpr double RATE_PER_MILE = 1.00;

public:
    EconomyRide(const std::string& id, const std::string& pickup,
                const std::string& dropoff, double dist)
        : Ride(id, pickup, dropoff, dist) {}
    
    EconomyRide(const std::string& id, const std::string& pickup,
                const std::string& dropoff, const std::vector<std::string>& stops, double dist)
        : Ride(id, pickup, dropoff, stops, dist) {}
    
    double fare() const override {
        return BASE_FARE + (distance * RATE_PER_MILE) + getMultiStopSurcharge();
    }
    
    std::string getRideType() const override {
        return "EconomyRide";
    }
};

class SharedRide : public Ride {
private:
    static constexpr double BASE_FARE = 1.00;
    static constexpr double RATE_PER_MILE = 0.80;
    std::vector<std::string> sharedRiders;
    int maxRiders;

public:
    SharedRide(const std::string& id, const std::string& pickup,
               const std::string& dropoff, double dist, int maxCapacity = 4)
        : Ride(id, pickup, dropoff, dist), maxRiders(maxCapacity) {}
    
    bool addSharedRider(const std::string& riderName) {
        if (sharedRiders.size() < static_cast<size_t>(maxRiders)) {
            sharedRiders.push_back(riderName);
            return true;
        }
        return false;
    }
    
    std::vector<std::string> getSharedRiders() const { return sharedRiders; }
    
    int getRiderCount() const { return sharedRiders.size(); }
    
    double fare() const override {
        double totalFare = BASE_FARE + (distance * RATE_PER_MILE) + getMultiStopSurcharge();
        return totalFare;
    }
    
    double farePerRider() const {
        int count = std::max(1, getRiderCount());
        return fare() / count;
    }
    
    std::string getRideType() const override {
        return "SharedRide";
    }
    
    std::string rideDetails() const override {
        std::ostringstream oss;
        oss << Ride::rideDetails();
        oss << "\nShared Riders: " << sharedRiders.size() << "/" << maxRiders;
        if (!sharedRiders.empty()) {
            oss << " (";
            for (size_t i = 0; i < sharedRiders.size(); ++i) {
                oss << sharedRiders[i];
                if (i < sharedRiders.size() - 1) oss << ", ";
            }
            oss << ")";
        }
        oss << "\nFare Per Rider: $" << std::fixed << std::setprecision(2) << farePerRider();
        return oss.str();
    }
};

#endif
