Object subclass: #RideSharingDemo
    instanceVariableNames: ''
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing-Demo'

RideSharingDemo class >> printSection: title
    Transcript cr; show: (String new: 70 withAll: $=); cr.
    Transcript show: ((String new: ((70 - title size) // 2) withAll: Character space), title); cr.
    Transcript show: (String new: 70 withAll: $=); cr; cr.

RideSharingDemo class >> demonstratePolymorphism
    | rides totalDistance totalFare sharedRide stops1 stops2 |
    
    self printSection: 'POLYMORPHISM DEMONSTRATION'.
    
    rides := OrderedCollection new.
    rides add: ((StandardRide new) initializeWithID: 'R001' pickup: 'Downtown' dropoff: 'Airport' distance: 15.5; yourself).
    rides add: ((PremiumRide new) initializeWithID: 'R002' pickup: 'Hotel Plaza' dropoff: 'Business District' distance: 8.2; yourself).
    rides add: ((EconomyRide new) initializeWithID: 'R003' pickup: 'Train Station' dropoff: 'University' distance: 5.0; yourself).
    
    stops1 := OrderedCollection with: 'Gas Station' with: 'Restaurant'.
    rides add: ((StandardRide new) initializeWithID: 'R004' pickup: 'Mall' dropoff: 'Hospital' stops: stops1 distance: 5.5; yourself).
    
    stops2 := OrderedCollection with: 'Conference Center' with: 'Hotel'.
    rides add: ((PremiumRide new) initializeWithID: 'R005' pickup: 'Airport' dropoff: 'Luxury Resort' stops: stops2 distance: 28.0 vehicleType: 'Executive SUV'; yourself).
    
    sharedRide := (SharedRide new) initializeWithID: 'R006' pickup: 'University' dropoff: 'Stadium' distance: 7.0; yourself.
    sharedRide addSharedRider: 'Alice'.
    sharedRide addSharedRider: 'Bob'.
    sharedRide addSharedRider: 'Charlie'.
    rides add: sharedRide.
    
    Transcript show: '🚗 Processing various ride types polymorphically:'; cr; cr.
    
    totalDistance := 0.0.
    totalFare := 0.0.
    
    rides do: [ :ride |
        Transcript show: (ride rideType padRightTo: 15); show: ' - '; show: ride rideID.
        ride hasMultipleStops ifTrue: [
            Transcript show: ' [🚿'; show: ride multiStops size asString; show: ' stops]' ].
        Transcript cr.
        Transcript show: '  Route: '; show: ride pickupLocation; show: ' → '; show: ride dropoffLocation; cr.
        Transcript show: '  Distance: '; show: ride distance asString; show: ' mi | Fare: $'; 
                   show: (ride fare asFloat printShowingDecimalPlaces: 2); cr; cr.
        totalDistance := totalDistance + ride distance.
        totalFare := totalFare + ride fare ].
    
    Transcript show: (String new: 60 withAll: $-); cr.
    Transcript show: 'Total Distance: '; show: totalDistance asString; show: ' miles'; cr.
    Transcript show: 'Total Fare: $'; show: (totalFare asFloat printShowingDecimalPlaces: 2); cr.
    
    ^ rides

RideSharingDemo class >> demonstrateEncapsulation: rides driver1: driver1 driver2: driver2 rider1: rider1 rider2: rider2
    | sharedRide |
    self printSection: 'ENCAPSULATION DEMONSTRATION'.
    
    Transcript show: '👤 Created Drivers:'; cr; cr.
    Transcript show: 'Driver(Name: '; show: driver1 name; show: ', Rating: '; 
               show: (driver1 rating asFloat printShowingDecimalPlaces: 1); show: '★)'; cr.
    Transcript show: 'Driver(Name: '; show: driver2 name; show: ', Rating: '; 
               show: (driver2 rating asFloat printShowingDecimalPlaces: 1); show: '★)'; cr; cr.
    
    Transcript show: '👥 Created Riders:'; cr; cr.
    Transcript show: 'Rider(Name: '; show: rider1 name; show: ', Total Rides: '; 
               show: rider1 totalRides asString; show: ')'; cr.
    Transcript show: 'Rider(Name: '; show: rider2 name; show: ', Total Rides: '; 
               show: rider2 totalRides asString; show: ')'; cr; cr.
    
    Transcript show: '📱 Riders requesting rides:'; cr; cr.
    rider1 requestRide: (rides at: 1).
    rider1 requestRide: (rides at: 3).
    rider2 requestRide: (rides at: 2).
    rider2 requestRide: (rides at: 5).
    
    Transcript cr; show: '💰 Shared ride demonstration (Ride splitting):'; cr.
    sharedRide := rides at: 6.
    Transcript show: '  Total fare: $'; show: (sharedRide fare asFloat printShowingDecimalPlaces: 2); cr.
    Transcript show: '  Fare per rider: $'; show: (sharedRide farePerRider asFloat printShowingDecimalPlaces: 2); cr.
    Transcript show: '  Riders: '; show: sharedRide riderCount asString; show: '/4 seats filled'; cr.
    
    Transcript cr; show: '🚗 Drivers completing rides:'; cr; cr.
    driver1 status: 'On Trip'.
    driver1 addRide: (rides at: 1).
    driver1 addRide: (rides at: 3).
    driver1 addRide: (rides at: 4).
    driver1 status: 'Available'.
    
    driver2 status: 'On Trip'.
    driver2 addRide: (rides at: 2).
    driver2 addRide: (rides at: 5).
    driver2 addRide: (rides at: 6).
    driver2 status: 'Available'.

RideSharingDemo class >> demonstrateInheritance
    | rides futureTime scheduledRide |
    
    self printSection: 'INHERITANCE DEMONSTRATION'.
    
    Transcript show: '📋 Detailed Ride Information (showing inherited and overridden methods):'; cr; cr.
    
    rides := OrderedCollection new.
    rides add: ((StandardRide new) initializeWithID: 'R100' pickup: 'City Center' dropoff: 'Suburbs' distance: 12.0; yourself).
    rides add: ((PremiumRide new) initializeWithID: 'R101' pickup: 'Executive Tower' dropoff: 'Private Airport' distance: 20.0 vehicleType: 'Mercedes S-Class'; yourself).
    rides add: ((EconomyRide new) initializeWithID: 'R102' pickup: 'Bus Station' dropoff: 'Local Market' distance: 3.5; yourself).
    
    futureTime := DateAndTime now + 2 hours.
    scheduledRide := (StandardRide new) initializeWithID: 'R103' pickup: 'Home' dropoff: 'Office' distance: 10.0; yourself.
    scheduledRide scheduleRide: futureTime.
    rides add: scheduledRide.
    
    rides do: [ :ride |
        Transcript show: ride rideDetails; cr; cr.
        Transcript show: (String new: 60 withAll: $-); cr; cr ].

RideSharingDemo class >> displaySummary: driver1 driver2: driver2 rider1: rider1 rider2: rider2
    self printSection: 'SYSTEM SUMMARY'.
    
    Transcript show: driver1 driverInfo; cr.
    Transcript show: driver1 listRides; cr.
    Transcript show: driver1 getEarningsAnalytics; cr; cr.
    
    Transcript show: driver2 driverInfo; cr.
    Transcript show: driver2 listRides; cr.
    Transcript show: driver2 getEarningsAnalytics; cr; cr.
    
    Transcript show: rider1 riderInfo; cr.
    Transcript show: rider1 viewRides; cr.
    
    Transcript show: rider2 riderInfo; cr.
    Transcript show: rider2 viewRides; cr.

RideSharingDemo class >> run
    | driver1 driver2 rider1 rider2 rides |
    
    Transcript cr; show: (String new: 70 withAll: $=); cr.
    Transcript show: '🚗 RIDE SHARING SYSTEM - OOP DEMONSTRATION'; cr.
    Transcript show: (String new: 70 withAll: $=); cr.
    Transcript cr; show: 'Demonstrating Object-Oriented Programming Principles:'; cr.
    Transcript show: '  • Encapsulation: Private attributes with controlled access'; cr.
    Transcript show: '  • Inheritance: Base Ride class with specialized subclasses'; cr.
    Transcript show: '  • Polymorphism: Overridden fare method across ride types'; cr.
    Transcript cr; show: '✨ Advanced Features:'; cr.
    Transcript show: '  ✓ Multi-Stop Rides: Add waypoints to your journey'; cr.
    Transcript show: '  ✓ Ride Scheduling: Schedule rides for future times'; cr.
    Transcript show: '  ✓ Ride Splitting: Share rides and split costs'; cr.
    Transcript show: '  ✓ Driver Earnings Analytics: Detailed performance insights'; cr.
    
    driver1 := (Driver new) initializeWithID: 'D001' name: 'Sarah Johnson' rating: 4.8; yourself.
    driver2 := (Driver new) initializeWithID: 'D002' name: 'Michael Chen' rating: 4.9; yourself.
    rider1 := (Rider new) initializeWithID: 'U001' name: 'Emily Williams' paymentMethod: 'Credit Card'; yourself.
    rider2 := (Rider new) initializeWithID: 'U002' name: 'David Brown' paymentMethod: 'Digital Wallet'; yourself.
    
    rides := self demonstratePolymorphism.
    self demonstrateEncapsulation: rides driver1: driver1 driver2: driver2 rider1: rider1 rider2: rider2.
    self demonstrateInheritance.
    self displaySummary: driver1 driver2: driver2 rider1: rider1 rider2: rider2.
    
    self printSection: 'PROGRAM COMPLETED'.
    Transcript show: 'All OOP principles successfully demonstrated! ✨'; cr.
    Transcript show: 'Advanced features showcased: Multi-stops, Scheduling, Ride Splitting, Earnings Analytics'; cr; cr.
