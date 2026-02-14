Object subclass: #Rider
    instanceVariableNames: 'riderID name paymentMethod requestedRides totalSpent'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing-Core'

Rider >> initialize
    super initialize.
    requestedRides := OrderedCollection new.
    totalSpent := 0.0.
    paymentMethod := 'Credit Card'.

Rider >> initializeWithID: id name: riderName paymentMethod: payment
    self initialize.
    riderID := id.
    name := riderName.
    paymentMethod := payment.

Rider >> riderID
    ^ riderID

Rider >> name
    ^ name

Rider >> paymentMethod
    ^ paymentMethod

Rider >> paymentMethod: method
    paymentMethod := method

Rider >> totalSpent
    ^ totalSpent

Rider >> totalRides
    ^ requestedRides size

Rider >> requestedRides
    ^ requestedRides

Rider >> requestRide: ride
    requestedRides add: ride.
    totalSpent := totalSpent + ride fare.
    Transcript show: 'Ride ', ride rideID, ' requested by ', name; cr.
    Transcript show: '  Estimated fare: $', (ride fare asFloat printShowingDecimalPlaces: 2); cr.

Rider >> cancelRide: rideID
    requestedRides do: [ :ride |
        ((ride rideID = rideID) and: [ ride status = 'Pending' ]) ifTrue: [
            ride status: 'Cancelled'.
            totalSpent := totalSpent - ride fare.
            Transcript show: 'Ride ', rideID, ' has been cancelled'; cr.
            ^ true ] ].
    
    Transcript show: 'Could not cancel ride ', rideID, ' (not found or already completed)'; cr.
    ^ false

Rider >> completedRidesCount
    ^ requestedRides count: [ :ride | ride status = 'Completed' ]

Rider >> riderInfo
    | stream completedRides avgFare |
    stream := WriteStream on: String new.
    completedRides := self completedRidesCount.
    avgFare := completedRides = 0 
        ifTrue: [ 0.0 ]
        ifFalse: [ totalSpent / completedRides ].
    
    stream cr; nextPutAll: (String new: 50 withAll: $=); cr.
    stream nextPutAll: 'RIDER PROFILE'; cr.
    stream nextPutAll: (String new: 50 withAll: $=); cr.
    stream nextPutAll: 'Rider ID: '; nextPutAll: riderID asString; cr.
    stream nextPutAll: 'Name: '; nextPutAll: name; cr.
    stream nextPutAll: 'Payment Method: '; nextPutAll: paymentMethod; cr.
    stream nextPutAll: 'Total Rides Requested: '; nextPutAll: requestedRides size asString; cr.
    stream nextPutAll: 'Completed Rides: '; nextPutAll: completedRides asString; cr.
    stream nextPutAll: 'Total Spent: $'; nextPutAll: (totalSpent asFloat printShowingDecimalPlaces: 2); cr.
    stream nextPutAll: 'Average Fare: $'; nextPutAll: (avgFare asFloat printShowingDecimalPlaces: 2); cr.
    stream nextPutAll: (String new: 50 withAll: $=).
    ^ stream contents

Rider >> viewRides
    | stream |
    requestedRides isEmpty ifTrue: [ ^ 'No rides requested yet.' ].
    
    stream := WriteStream on: String new.
    stream cr; nextPutAll: 'Ride History for '; nextPutAll: name; nextPutAll: ':'; cr.
    stream nextPutAll: (String new: 60 withAll: $=); cr.
    
    requestedRides withIndexDo: [ :ride :index |
        stream cr; nextPutAll: index asString; nextPutAll: '. '; nextPutAll: ride rideID.
        stream nextPutAll: ' - '; nextPutAll: ride status; cr.
        stream nextPutAll: '   '; nextPutAll: ride pickupLocation; nextPutAll: ' → '.
        stream nextPutAll: ride dropoffLocation; cr.
        stream nextPutAll: '   Distance: '; nextPutAll: ride distance asString; nextPutAll: ' mi | Fare: $'.
        stream nextPutAll: (ride fare asFloat printShowingDecimalPlaces: 2); cr ].
    
    ^ stream contents
