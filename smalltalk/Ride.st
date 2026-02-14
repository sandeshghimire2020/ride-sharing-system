Object subclass: Ride [
    | rideID pickupLocation dropoffLocation multiStops distance timestamp scheduledTime isScheduled status |

    initialize [
        super initialize.
        status := 'Pending'.
        timestamp := DateTime now.
        multiStops := OrderedCollection new.
        isScheduled := false.
        scheduledTime := nil.
    ]

Ride >> initializeWithID: id pickup: pickup dropoff: dropoff distance: dist
    self initialize.
    rideID := id.
    pickupLocation := pickup.
    dropoffLocation := dropoff.
    distance := dist.

Ride >> initializeWithID: id pickup: pickup dropoff: dropoff stops: stops distance: dist
    self initializeWithID: id pickup: pickup dropoff: dropoff distance: dist.
    multiStops := stops.

Ride >> rideID
    ^ rideID

Ride >> pickupLocation
    ^ pickupLocation

Ride >> dropoffLocation
    ^ dropoffLocation

Ride >> distance
    ^ distance

Ride >> status
    ^ status

Ride >> status: newStatus
    (#('Pending' 'In Progress' 'Completed' 'Cancelled' 'Scheduled') includes: newStatus)
        ifTrue: [ status := newStatus ]
        ifFalse: [ self error: 'Invalid status' ].

Ride >> timestamp
    ^ timestamp

Ride >> multiStops
    ^ multiStops

Ride >> hasMultipleStops
    ^ multiStops notEmpty

Ride >> addStop: stop
    multiStops add: stop.
    distance := distance + 2.0.

Ride >> scheduleRide: futureTime
    futureTime > timestamp ifTrue: [
        scheduledTime := futureTime.
        isScheduled := true.
        status := 'Scheduled' ].

Ride >> isScheduled
    ^ isScheduled

Ride >> scheduledTime
    ^ scheduledTime

Ride >> fare
    self subclassResponsibility

Ride >> rideType
    self subclassResponsibility

Ride >> multiStopSurcharge
    ^ multiStops size * 1.5

Ride >> rideDetails
    | stream |
    stream := WriteStream on: String new.
    stream nextPutAll: 'Ride ID: '; nextPutAll: rideID asString; cr.
    stream nextPutAll: 'Type: '; nextPutAll: self rideType; cr.
    stream nextPutAll: 'From: '; nextPutAll: pickupLocation; cr.
    multiStops notEmpty ifTrue: [
        stream nextPutAll: 'Stops: '.
        multiStops withIndexDo: [ :stop :index |
            stream nextPutAll: stop.
            index < multiStops size ifTrue: [ stream nextPutAll: ' → ' ] ].
        stream cr ].
    stream nextPutAll: 'To: '; nextPutAll: dropoffLocation; cr.
    stream nextPutAll: 'Distance: '; nextPutAll: distance asString; nextPutAll: ' miles'; cr.
    stream nextPutAll: 'Fare: $'; nextPutAll: (self fare asFloat printShowingDecimalPlaces: 2); cr.
    stream nextPutAll: 'Status: '; nextPutAll: status; cr.
    isScheduled ifTrue: [
        stream nextPutAll: 'Scheduled For: '; nextPutAll: scheduledTime asString; cr ].
    stream nextPutAll: 'Timestamp: '; nextPutAll: timestamp asString.
    ^ stream contents


Ride subclass: #StandardRide
    instanceVariableNames: ''
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing-Core'

StandardRide class >> baseFare
    ^ 2.50

StandardRide class >> ratePerMile
    ^ 1.50

StandardRide >> fare
    ^ self class baseFare + (distance * self class ratePerMile) + self multiStopSurcharge

StandardRide >> rideType
    ^ 'StandardRide'


Ride subclass: #PremiumRide
    instanceVariableNames: 'vehicleType'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing-Core'

PremiumRide class >> baseFare
    ^ 5.00

PremiumRide class >> ratePerMile
    ^ 2.50

PremiumRide class >> luxurySurcharge
    ^ 3.00

PremiumRide >> initializeWithID: id pickup: pickup dropoff: dropoff distance: dist vehicleType: vehicle
    self initializeWithID: id pickup: pickup dropoff: dropoff distance: dist.
    vehicleType := vehicle.

PremiumRide >> initializeWithID: id pickup: pickup dropoff: dropoff stops: stops distance: dist vehicleType: vehicle
    self initializeWithID: id pickup: pickup dropoff: dropoff stops: stops distance: dist.
    vehicleType := vehicle.

PremiumRide >> initializeWithID: id pickup: pickup dropoff: dropoff distance: dist
    self initializeWithID: id pickup: pickup dropoff: dropoff distance: dist vehicleType: 'Luxury Sedan'.

PremiumRide >> vehicleType
    ^ vehicleType

PremiumRide >> fare
    ^ self class baseFare + (distance * self class ratePerMile) + self class luxurySurcharge + self multiStopSurcharge

PremiumRide >> rideType
    ^ 'PremiumRide'

PremiumRide >> rideDetails
    | details |
    details := super rideDetails.
    ^ details, String cr, 'Vehicle Type: ', vehicleType


Ride subclass: #EconomyRide
    instanceVariableNames: ''
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing-Core'

EconomyRide class >> baseFare
    ^ 1.50

EconomyRide class >> ratePerMile
    ^ 1.00

EconomyRide >> fare
    ^ self class baseFare + (distance * self class ratePerMile) + self multiStopSurcharge

EconomyRide >> rideType
    ^ 'EconomyRide'


Ride subclass: #SharedRide
    instanceVariableNames: 'sharedRiders maxRiders'
    classVariableNames: ''
    poolDictionaries: ''
    category: 'RideSharing-Core'

SharedRide class >> baseFare
    ^ 1.00

SharedRide class >> ratePerMile
    ^ 0.80

SharedRide >> initializeWithID: id pickup: pickup dropoff: dropoff distance: dist maxCapacity: capacity
    self initializeWithID: id pickup: pickup dropoff: dropoff distance: dist.
    sharedRiders := OrderedCollection new.
    maxRiders := capacity.

SharedRide >> initializeWithID: id pickup: pickup dropoff: dropoff distance: dist
    self initializeWithID: id pickup: pickup dropoff: dropoff distance: dist maxCapacity: 4.

SharedRide >> addSharedRider: riderName
    sharedRiders size < maxRiders ifTrue: [
        sharedRiders add: riderName.
        ^ true ].
    ^ false

SharedRide >> sharedRiders
    ^ sharedRiders

SharedRide >> riderCount
    ^ sharedRiders size

SharedRide >> fare
    | totalFare |
    totalFare := self class baseFare + (distance * self class ratePerMile) + self multiStopSurcharge.
    ^ totalFare

SharedRide >> farePerRider
    | count |
    count := self riderCount max: 1.
    ^ self fare / count

SharedRide >> rideType
    ^ 'SharedRide'

SharedRide >> rideDetails
    | stream |
    stream := WriteStream on: String new.
    stream nextPutAll: super rideDetails; cr.
    stream nextPutAll: 'Shared Riders: '; nextPutAll: sharedRiders size asString; 
           nextPutAll: '/'; nextPutAll: maxRiders asString.
    sharedRiders notEmpty ifTrue: [
        stream nextPutAll: ' ('.
        sharedRiders withIndexDo: [ :rider :index |
            stream nextPutAll: rider.
            index < sharedRiders size ifTrue: [ stream nextPutAll: ', ' ] ].
        stream nextPutAll: ')' ].
    stream cr; nextPutAll: 'Fare Per Rider: $'; 
           nextPutAll: (self farePerRider asFloat printShowingDecimalPlaces: 2).
    ^ stream contents
