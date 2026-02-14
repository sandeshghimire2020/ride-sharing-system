Object subclass: #Driver
    instanceVariableNames: 'driverID name rating assignedRides totalEarnings status earningsByRideType earningsByHour'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing-Core'

Driver >> initialize
    super initialize.
    assignedRides := OrderedCollection new.
    totalEarnings := 0.0.
    status := 'Available'.
    rating := 5.0.
    earningsByRideType := Dictionary new.
    earningsByHour := Dictionary new.

Driver >> initializeWithID: id name: driverName rating: initialRating
    self initialize.
    driverID := id.
    name := driverName.
    self rating: initialRating.

Driver >> driverID
    ^ driverID

Driver >> name
    ^ name

Driver >> rating
    ^ rating

Driver >> rating: newRating
    (newRating between: 0.0 and: 5.0)
        ifTrue: [ rating := newRating ]
        ifFalse: [ 
            Transcript show: 'Warning: Rating must be between 0.0 and 5.0. Setting to 5.0.'; cr.
            rating := 5.0 ].

Driver >> totalEarnings
    ^ totalEarnings

Driver >> status
    ^ status

Driver >> status: newStatus
    (#('Available' 'On Trip' 'Offline') includes: newStatus)
        ifTrue: [ status := newStatus ]
        ifFalse: [ Transcript show: 'Invalid status. Must be Available, On Trip, or Offline.'; cr ].

Driver >> assignedRides
    ^ assignedRides

Driver >> totalRides
    ^ assignedRides size

Driver >> addRide: ride
    | rideFare rideType hour |
    assignedRides add: ride.
    rideFare := ride fare.
    totalEarnings := totalEarnings + rideFare.
    ride status: 'Completed'.
    
    rideType := ride rideType.
    earningsByRideType at: rideType put: ((earningsByRideType at: rideType ifAbsent: [0.0]) + rideFare).
    
    hour := DateAndTime now hour.
    earningsByHour at: hour put: ((earningsByHour at: hour ifAbsent: [0.0]) + rideFare).
    
    Transcript show: 'Ride ', ride rideID, ' added to driver ', name, '''s history'; cr.

Driver >> driverInfo
    | stream avgFare |
    stream := WriteStream on: String new.
    avgFare := assignedRides isEmpty 
        ifTrue: [ 0.0 ]
        ifFalse: [ totalEarnings / assignedRides size ].
    
    stream cr; nextPutAll: (String new: 50 withAll: $=); cr.
    stream nextPutAll: 'DRIVER PROFILE'; cr.
    stream nextPutAll: (String new: 50 withAll: $=); cr.
    stream nextPutAll: 'Driver ID: '; nextPutAll: driverID asString; cr.
    stream nextPutAll: 'Name: '; nextPutAll: name; cr.
    stream nextPutAll: 'Rating: '; nextPutAll: (rating asFloat printShowingDecimalPlaces: 1); nextPutAll: ' ★'; cr.
    stream nextPutAll: 'Status: '; nextPutAll: status; cr.
    stream nextPutAll: 'Total Rides: '; nextPutAll: assignedRides size asString; cr.
    stream nextPutAll: 'Total Earnings: $'; nextPutAll: (totalEarnings asFloat printShowingDecimalPlaces: 2); cr.
    stream nextPutAll: 'Average Fare: $'; nextPutAll: (avgFare asFloat printShowingDecimalPlaces: 2); cr.
    stream nextPutAll: (String new: 50 withAll: $=).
    ^ stream contents

Driver >> listRides
    | stream |
    assignedRides isEmpty ifTrue: [ ^ 'No rides completed yet.' ].
    
    stream := WriteStream on: String new.
    stream cr; nextPutAll: 'Rides for '; nextPutAll: name; nextPutAll: ':'; cr.
    stream nextPutAll: (String new: 50 withAll: $-); cr.
    
    assignedRides withIndexDo: [ :ride :index |
        stream nextPutAll: index asString; nextPutAll: '. '.
        stream nextPutAll: ride rideType; nextPutAll: ' (ID: '; nextPutAll: ride rideID; nextPutAll: ', $'.
        stream nextPutAll: (ride fare asFloat printShowingDecimalPlaces: 2); nextPutAll: ')'; cr ].
    
    ^ stream contents

Driver >> getEarningsAnalytics
    | stream sortedHours |
    assignedRides isEmpty ifTrue: [ ^ 'No earnings data available yet.' ].
    
    stream := WriteStream on: String new.
    
    stream cr; nextPutAll: (String new: 60 withAll: $=); cr.
    stream nextPutAll: 'EARNINGS ANALYTICS FOR '; nextPutAll: name; cr.
    stream nextPutAll: (String new: 60 withAll: $=); cr; cr.
    
    stream nextPutAll: '💰 Earnings by Ride Type:'; cr.
    earningsByRideType keysAndValuesDo: [ :rideType :earnings |
        | percentage |
        percentage := (earnings / totalEarnings) * 100.
        stream nextPutAll: '  '; nextPutAll: (rideType padRightTo: 20).
        stream nextPutAll: '$'; nextPutAll: ((earnings asFloat printShowingDecimalPlaces: 2) padLeftTo: 8).
        stream nextPutAll: ' ('; nextPutAll: (percentage asFloat printShowingDecimalPlaces: 2); nextPutAll: '%)'; cr ].
    
    stream cr; nextPutAll: '⏰ Peak Earning Hours:'; cr.
    sortedHours := earningsByHour associations asSortedCollection: [ :a :b | a value > b value ].
    sortedHours first: (sortedHours size min: 5) do: [ :assoc |
        | hour earnings |
        hour := assoc key.
        earnings := assoc value.
        stream nextPutAll: '  '; nextPutAll: (hour asString padLeftTo: 2); nextPutAll: ':00 - '.
        stream nextPutAll: ((hour + 1) asString padLeftTo: 2); nextPutAll: ':00  $'.
        stream nextPutAll: (earnings asFloat printShowingDecimalPlaces: 2); cr ].
    
    stream cr; nextPutAll: '📊 Summary Statistics:'; cr.
    stream nextPutAll: '  Total Rides: '; nextPutAll: assignedRides size asString; cr.
    stream nextPutAll: '  Total Earnings: $'; nextPutAll: (totalEarnings asFloat printShowingDecimalPlaces: 2); cr.
    stream nextPutAll: '  Average per Ride: $'; nextPutAll: ((totalEarnings / assignedRides size) asFloat printShowingDecimalPlaces: 2); cr.
    
    stream nextPutAll: '  Highest Fare: $'.
    stream nextPutAll: ((assignedRides max: [ :ride | ride fare ]) fare asFloat printShowingDecimalPlaces: 2).
    stream nextPutAll: ' ('; nextPutAll: (assignedRides max: [ :ride | ride fare ]) rideType; nextPutAll: ')'; cr.
    
    stream nextPutAll: (String new: 60 withAll: $=); cr.
    
    ^ stream contents
