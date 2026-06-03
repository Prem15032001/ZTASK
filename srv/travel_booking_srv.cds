using ztravel_booking from '../db/travel_booking';

service TravelBookingService {

    @odata.draft.enabled    
    entity Travels as projection on ztravel_booking.Travel 
        actions {
            action Accept( ) returns String;
    action Reject( ) returns String;
        
    }
    // {
    //     *,
    //     bookings : redirected to Bookings,
    //     agency   : redirected to Agencies,
    //     customer : redirected to Customers
    // }
    entity Bookings as projection on ztravel_booking.Booking;
    
    // {
    //     *,
    //     travels   : redirected to Travels,
    //     customer  : redirected to Customers,
    //     connection: redirected to Connections,
    //     flight    : redirected to Flights
    // }

    entity Agencies as projection on ztravel_booking.Agency;
    entity Customers as projection on ztravel_booking.Customer;
    entity Flights as projection on ztravel_booking.Flight;
    entity Carriers as projection on ztravel_booking.Carrier;
    entity Connections as projection on ztravel_booking.Connection;
    entity CurrencyCodes as projection on ztravel_booking.CurrencyCode;

}

annotate TravelBookingService.Travels with @UI.LineItem :[
{Value : travel_uuid,Label : 'Travel UUID',Position : 10},
{Value : travelId,Label : 'Travel ID',Position : 20},
{Value : agencyId,Label : 'Agency ID',Position : 25},
{Value : customerId,Label : 'Customer ID',Position : 26},
{Value : beginDate,Label : 'Begin Date',Position : 30},
{Value : endDate,Label : 'End Date',Position : 40},
{Value : bookingFee,Label : 'Booking Fee',Position : 45},
{Value : totalPrice,Label : 'Total Price',Position : 50},
{Value : description,Label : 'Description',Position : 55},
{Value : overallStatus,Label : 'Overall Status',Position : 60},
{
Action : 'TravelBookingService.Accept',
Label : 'Accept',
$Type:'UI.DataFieldForAction'
},
{
    Action : 'TravelBookingService.Reject',
    Label : 'Reject',
    $Type:'UI.DataFieldForAction'
}

];

annotate TravelBookingService.Travels with @UI.Identification#travels :[
{Value : travel_uuid,Label : 'Travel UUID',Position : 10},
{Value : travelId,Label : 'Travel ID',Position : 20},
{Value : agencyId,Label : 'Agency ID',Position : 25},
{Value : customerId,Label : 'Customer ID',Position : 26},
{Value : beginDate,Label : 'Begin Date',Position : 30},
{Value : endDate,Label : 'End Date',Position : 40},
{Value : bookingFee,Label : 'Booking Fee',Position : 45},
{Value : totalPrice,Label : 'Total Price',Position : 50},
{Value : description,Label : 'Description',Position : 55},
{Value : overallStatus,Label : 'Overall Status',Position : 60},
{
Action : 'TravelBookingService.Accept',
Label : 'Accept',
$Type:'UI.DataFieldForAction'
},
{
    Action : 'TravelBookingService.Reject',
    Label : 'Reject',
    $Type:'UI.DataFieldForAction'
}

];

annotate TravelBookingService.Travels with @UI.Facets :[
    {
        Label:'Travel Details',
        $Type:'UI.ReferenceFacet',
        Target : '@UI.Identification#travels'
    },
    {
        Label:'Booking Details',
        $Type:'UI.ReferenceFacet',
        Target : 'bookings/@UI.LineItem'
    },
    {
        Label:'Agency Details',
        $Type:'UI.ReferenceFacet',
        Target : 'agency/@UI.Identification#agencies'
    },
    {
        Label:'Customer Details',
        $Type:'UI.ReferenceFacet',
        Target : 'customer/@UI.Identification#customers'
    }
];

annotate TravelBookingService.Bookings with @UI.LineItem :[
{Value : booking_uuid,Label : 'Booking UUID',Position : 10},
{Value : travel_uuid,Label : 'Travel UUID',Position : 15},
{Value : bookingId,Label : 'Booking ID',Position : 20},
{Value : bookingDate,Label : 'Booking Date',Position : 30},
{Value : customerId,Label : 'Customer ID',Position : 40},
{Value : carrierId,Label : 'Carrier ID',Position : 50},
{Value : connectionId,Label : 'Connection ID',Position : 60},
{Value : flightDate,Label : 'Flight Date',Position : 70},
{Value:  flightPrice,Label : 'Flight Price',Position : 80},
{Value : currencyCode,Label : 'Currency Code',Position : 90}
];

annotate TravelBookingService.Bookings with @UI.Facets :[
    {
        Label:'Booking Details',
        $Type:'UI.ReferenceFacet',
        Target : '@UI.Identification#bookings'
    }
    ,
    {
        Label:'Flight Details',
        $Type:'UI.ReferenceFacet',
        Target : 'flight/@UI.Identification#flights'
    }

];

annotate TravelBookingService.Bookings with @UI.Identification#bookings :[
{Value : booking_uuid,Label : 'Booking UUID',Position : 10},
{Value : travel_uuid,Label : 'Travel UUID',Position : 15},
{Value : bookingId,Label : 'Booking ID',Position : 20},
{Value : bookingDate,Label : 'Booking Date',Position : 30},
{Value : customerId,Label : 'Customer ID',Position : 40},
{Value : carrierId,Label : 'Carrier ID',Position : 50},
{Value : connectionId,Label : 'Connection ID',Position : 60},
{Value : flightDate,Label : 'Flight Date',Position : 70},
{Value:flightPrice,Label : 'Flight Price',Position : 80},
{Value : currencyCode,Label : 'Currency Code',Position : 90},
];

annotate TravelBookingService.Agencies with @UI.Identification#agencies :[
{Value : agency_id,Label : 'Agency ID',Position : 10},
{Value : name,Label : 'Name',Position : 20},
{Value : street,Label : 'Street',Position : 30},
{Value : postal_code,Label : 'Postal Code',Position : 40},
{Value : city,Label : 'City',Position : 50},
{Value : country_code,Label : 'Country Code',Position : 60},
{Value : phone_number,Label : 'Phone Number',Position : 70},
{Value : email_address,Label : 'Email Address',Position : 80},
];

annotate TravelBookingService.Customers with @UI.Identification#customers :[
{Value : customer_id,Label : 'Customer ID',Position : 10},
{Value : first_name,Label : 'First Name',Position : 20},
{Value : last_name,Label : 'Last Name',Position : 30},
{Value : title,Label : 'Title',Position : 40},
{Value : street,Label : 'Street',Position : 50},
{Value : postal_code,Label : 'Postal Code',Position : 60},
{Value : city,Label : 'City',Position : 70},
{Value : country_code,Label : 'Country Code',Position : 80},
{Value : phone_number,Label : 'Phone Number',Position : 90},
{Value : email_address,Label : 'Email Address',Position : 100},
];

annotate TravelBookingService.Flights with @UI.Identification#flights : [
   {Value : carrier_id,Label : 'Carrier ID',Position : 10},
   {Value : connection_id,Label : 'Connection ID',Position : 20},
   {Value : flight_date,Label : 'Flight Date',Position : 30},
   {Value : price,Label : 'Price',Position : 40},
   {Value : currency_code,Label : 'Currency Code',Position : 50},
   {Value : plane_type_id,Label : 'Plane Type ID',Position : 60},
   {Value : seats_max,Label : 'Seats Max',Position : 70},
    {Value : seats_occupied,Label : 'Seats Occupied',Position : 80}
]
