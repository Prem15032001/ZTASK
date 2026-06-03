namespace ztravel_booking;
using { managed } from '@sap/cds/common';
entity Travel : managed {             //Travel Entity
   key travel_uuid : UUID;
    travelId : Integer; 
    agencyId : String(6); 
    customerId : String(6); 
    beginDate : Date; 
    endDate : Date;
    @Measures.ISOCurrency : currencyCode
    bookingFee : Decimal(15,2);
    @Measures.ISOCurrency : currencyCode
    totalPrice : Decimal(15,2);
    
    currencyCode : String(5);
    description : String(255);
    overallStatus : String(2);
     bookings : Composition of many Booking on bookings.travel_uuid = $self.travel_uuid;
     agency  : Association to one Agency on agency.agency_id = agencyId;
     customer : Association to one Customer on customer.customer_id = customerId;
     currency : Association to one CurrencyCode on currency.waers = currencyCode;
}

entity Flight : managed {                //Flight Entity
    key carrier_id    : String(3);       
  key connection_id : String(4);       
  key flight_date   : Date;            
    @Measures.ISOCurrency : currency_code
  price             : Decimal(16, 3);  
  currency_code     : String(3);       
  plane_type_id     : String(10);      
  seats_max         : Integer;         
  seats_occupied    : Integer;   
   connection  : Association to one Connection on connection.carrier_id = carrier_id
                 and connection.connection_id = connection_id;
  currency   : Association to one CurrencyCode on currency.waers = currency_code; 
  carriers : Association to one Carrier on carriers.carrier_id = carrier_id;
  bookings : Association to many Booking on bookings.carrierId = carrier_id and bookings.connectionId = connection_id
            and bookings.flightDate = flight_date; 
}

entity Carrier : managed {           //Carrier Entity
  key carrier_id : String(3);
   name : String(60);
   currency_code : String(5);

currency : Association to one CurrencyCode on currency.waers = currency_code;
flight : Association to many Flight on flight.carrier_id = carrier_id;
bookings : Association to many Booking on bookings.carrierId = carrier_id;
}



entity Connection {                       //Connection Entity
key carrier_id    : String(3);      
  key connection_id : String(4);     
  airport_from_id   : String(3);     
  airport_to_id     : String(3);      
  departure_time    : Time;           
  arrival_time      : Time;           
 // @Semantics.quantity.unitOfMeasure: 'distance_unit'
  @Measures.Unit : distance_unit
  distance          : Decimal(10, 4); 
  distance_unit     : String(3); 
  flight : Association to many Flight on flight.carrier_id = carrier_id and flight.connection_id = connection_id;
bookings : Association to many Booking on bookings.carrierId = carrier_id and bookings.connectionId = connection_id;
}

entity CurrencyCode {                //CurrencyCode Entity
key waers    : String(5);  
  isocd        : String(3);  
 altwr        : String(3);  
  gdatu        : Date;      
 xprimary     : Boolean;    

travels : Association to many Travel on travels.currencyCode = waers;
bookings : Association to many Booking on bookings.currencyCode = waers;
carriers : Association to many Carrier on carriers.currency_code = waers;
flight : Association to many Flight on flight.currency_code = waers;
}

entity Customer : managed {               //Customer Entity
 key customer_id       : String(6); 
  first_name            : String(40);
  last_name             : String(40);
  title                 : String(10); 
  street                : String(60);
  postal_code           : String(10);
  city                  : String(40);
  country_code          : String(3);  
  phone_number          : String(30);
  email_address         : String(256);
  last_changed_at       : Timestamp; 
  travels : Association to many Travel on travels.customerId = customer_id;
  bookings : Association to many Booking on bookings.customerId = customer_id;
}

entity Agency : managed {                //Agency Entity
    key agency_id         : String(6);
  name                  : String(80);
  street                : String(60);
  postal_code           : String(10);
  city                  : String(40);
  country_code          : String(3);  
  phone_number          : String(30);
  email_address         : String(256);
  web_address           : String(256);
  @Core.MediaType: mime_type
  @Core.ContentDisposition.Filename: filename
  attachment            : LargeBinary;
  mime_type             : String(128);
  filename              : String(256);
  last_changed_at       : Timestamp; 

  travels : Association to many Travel on travels.agencyId = agency_id;
}


entity Booking : managed {                 //Booking Entity
    key booking_uuid : UUID;
    bookingId      : Integer;
    travel_uuid       : UUID;
    bookingDate    : Date;
    customerId     : String(6);
    carrierId      : String(3);
    connectionId   : String(4);
    flightDate     : Date;
    @Measures.ISOCurrency : currencyCode
    flightPrice    : Decimal(15,2);
    currencyCode   : String(5);

travels : Association to one Travel on travels.travel_uuid = travel_uuid;
       customer : Association to one Customer on customer.customer_id = customerId;
    connection : Association to one Connection on connection.carrier_id = carrierId and connection.connection_id = connectionId;

     currency : Association to one CurrencyCode on currency.waers = currencyCode;
        carrier  : Association to one Carrier on carrier.carrier_id = carrierId;
     flight  : Association to one Flight on flight.carrier_id = carrierId and flight.connection_id = connectionId
               and flight.flight_date = flightDate;
}