-- --------------------------------------------------------------------------------------------------------------------- action 1 --
##  Create a database named AirCargo and 

create database AirCargo;

##  import ticket_details.csv, routes.csv, passengers_on_flights.csv, and 
##  customer.csv from the given resources into it.

show databases;
use aircargo;
show tables;

-- ---------------------------------------------------------------------------------------------------------------------- action 2 --
##  Create an ER diagram for the given airlines' database.

ER diagram (

+-----------------+   <books> +---------------------+ <includes> +--------------+
| CUSTOMER        |1---------M| TICKET_DETAILS      |M----------1|  ROUTES      |
+-----------------+           +---------------------+            +--------------+
| customer_id (PK)|           | p_date              |            | route_id (PK)|
| first_name      |           | customer_id (FK)    |            | flight_num   |
| last_name       |           | aircraft_id (FK)    |            | origin_air   |
| date_of_birth   |           | class_id            |            | dest_air     |
| gender          |           | no_of_tickets       |            | aircraft_id  |
+-----------------+           | a_code              |            | distance     |
       1                      | Price_per_ticket    |            +--------------+
       |                      | brand               |                   1
       |                      +---------------------+                   |
       |                                                                |
       |<includes>    +-----------------------+     <travels on>        |
       +-------------M| PASSENGERS_ON_FLIGHTS |M------------------------+                      
                      +-----------------------+                                     
                      | customer_id (FK)      |                                      
                      | aircraft_id (FK)      |                                      
                      | route_id (FK)         |                                      
                      | depart                |                                      
                      | arrival               |                                      
                      | seat_num              |                                      
                      | class_id              |                                      
                      | travel_date           | 
                      | flight_num            |                                
                      +-----------------------+
);                      

-- ---------------------------------------------------------------------------------------------------------------------- action 3 --
## Write a query to display all the passengers who have traveled on routes 01 to 25 from the passengers_on_flights table.

select
	c.customer_id,
    concat(c.first_name,'  ', c.last_name) as name,
    c.gender,
    p.route_id
from passengers_on_flights p
join customer c
on p.customer_id = c.customer_id
where p.route_id between 1 and 25
order by route_id;

SELECT *
FROM passengers_on_flights
WHERE route_id BETWEEN 1 AND 25
order by route_id;

-- ---------------------------------------------------------------------------------------------------------------------- action 4 --
## Write a query to identify the number of passengers and total revenue in business class from the ticket_details table.

select 
	count(class_id) as passenger_number,
    sum(Price_per_ticket) as total_revenue
from ticket_details
where class_id = 'business';

-- ---------------------------------------------------------------------------------------------------------------------- action 5 --
##  Write a query to display the full name of the customer by extracting the first name and last name from the customer table.

select
	concat(first_name, '  ', last_name) as full_name
from
	customer;

-- ---------------------------------------------------------------------------------------------------------------------- action 6 --
##  Write a query to extract the customers who have registered and booked a ticket from the customer and ticket_details tables.

select
	c.customer_id,
    concat(c.first_name, '  ', c.last_name) as name
from customer as c
join ticket_details as t
on c.customer_id = t.customer_id;

-- ---------------------------------------------------------------------------------------------------------------------- action 7 --
## Write a query to identify the customer’s first name and last name based on their customer ID and brand (Emirates) from the ticket_details table.

select
	t.customer_id,
    t.brand,
    c.first_name,
    c.last_name
from customer as c
join ticket_details as t
on c.customer_id = c.customer_id
group by t.customer_id, t.brand, c.first_name, c.last_name;


SELECT c.first_name, c.last_name
FROM customer as c
JOIN ticket_details as t 
ON c.customer_id = t.customer_id
WHERE t.customer_id = 2 AND t.brand = 'Emirates';

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 8 --
##  Write a query to identify the customers who have traveled by Economy Plus class using the sub-query on the passengers_on_flights table.

select 
	c.customer_id,
    concat(c.first_name, '  ', c.last_name) as name
from customer c
join passengers_on_flights p                                                     
on c.customer_id = p.customer_id
where customer_id in (
	select class_id
    from passengers_on_flights
    where class_id = 'economy plus'
);
##  इस logoc में माझा नहीं आया 

select 
	c.customer_id, 
    concat(c.first_name, '  ', c.last_name) as name
from customer c
where c.customer_id in(
    select p.customer_id
    from passengers_on_flights p
    where p.class_id = 'Economy Plus'
);

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 9 --
##  Write a query to determine whether the revenue has crossed 10000 using the IF clause on the ticket_details table.
# like as a if function in excel

select
	if(sum(price_per_ticket)>10000, 'revenue crossed 10000', 'revenue below 10000') as revenue_status
from ticket_details;

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 10 --
##  Write a query to create and grant access to a new user to perform database operations.

-- Create a new user
CREATE USER 'new_user'@'localhost' IDENTIFIED BY 'user_password';

# 'new_user'→ यह उपयोगकर्ता का  username है। आप अपनी आवश्यकता के अनुसार यहाँ नाम दे सकते हैं (जैसे 'darshan', 'app_user' आदि)।
# @ → user किस  hostसे connect होगा  यह दिखाने के लिए  symbol
# 'localhost' → यह उपयोगकर्ता केवल local machine (वही कंप्यूटर जहाँ MySQL चल रहा है) से ही लॉगिन कर पाएगा।
# IDENTIFIED BY → "पासवर्ड के रूप में क्या पहचाना जाएगा" यह दिखाने के लिए  keyword
# 'user_password' → user का पासवर्ड ( जैसे 'darsha1n#2345')

CREATE USER 'darshan'@'localhost' IDENTIFIED BY 'darsha1n#2345';

-- Grant all privileges to the new user on a specific database (e.g., your_database)
GRANT ALL PRIVILEGES ON your_database.* TO 'new_user'@'localhost';

# GRANT → अनुमति प्रदान करें
# ALL PRIVILEGES → इस यूज़र को full access मिलता है |
# ON → दिखाता है कि अनुमति किस ऑब्जेक्ट (डेटाबेस या तालिका) पर है।
# your_database → यहाँ आपके असली डेटाबेस का नाम है, उदाहरण: aircargo
# .* → इस डेटाबेस की  सभी टेबल
# TO → कीवर्ड यह बताता है कि किस यूज़र को privilege देने हैं।    
# 'new_user'@'localhost' → वही यूज़र जो पहले CREATE USER से बनाया गया था; host भी वही होना चाहिए।

GRANT ALL PRIVILEGES ON aircargo.* TO 'darshan'@'localhost';

-- Apply the changes
FLUSH PRIVILEGES;

# FLUSH → reload / refresh
# FLUSH PRIVILEGES MySQL को बताता है कि privilege table को अभी फिर से पढ़ें ताकि नई परमिशन तुरंत लागू हो जाएं।

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 11 --
##  Write a query to find the maximum ticket price for each class using window functions on the ticket_details table

select
	brand,
    class_id,
    Price_per_ticket,
	max(price_per_ticket) over(partition by class_id) as max_price_per_class
from ticket_details;

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 12 --
##  Write a query to extract the passengers whose route ID is 4 by improving the speed and performance of the passengers_on_flights table using the index.

-- CREATE INDEX on route_id
CREATE INDEX idx_route_id ON passengers_on_flights(route_id);

-- Then write a query to quickly get the list.
SELECT *
FROM passengers_on_flights
WHERE route_id = 4;

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 13 --
##  For route ID 4, write a query to view the execution plan of the passengers_on_flights table.

explain
select *
from passengers_on_flights
where route_id = 4;

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 14 --
##  Write a query to calculate the total price of all tickets booked by a customer across different aircraft IDs using the rollup function.

SELECT 
    customer_id,
    aircraft_id,
    SUM(Price_per_ticket) AS total_price
FROM ticket_details
GROUP BY customer_id, aircraft_id WITH ROLLUP;

# WITH ROLLUP → यह एक खास extension है जो extra समरी रो जोड़ता है:
# हर एक के लिए टोटल प्राइस(customer_id, aircraft_id)
# हर customer_id के लिए, aircraft_id NULL वाली एक लाइन, जहाँ उस कस्टमर के सभी aircraft_ids का total_price (sub-total) दिखेगा।
# आखिर में, customer_id और aircraft_id दोनों के साथ एक grand total row NULL होगी, जिसमें पूरी टेबल का total_price होगा।

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 15 --
##  Write a query to create a view with only business class customers and the airline brand.

create view business_class_customers as
select 
	c.customer_id,
    concat(c.first_name, '  ', c.last_name) as name,
    t.brand
from ticket_details t
join customer c
on t.customer_id = c.customer_id
where class_id = 'business';

select*
from business_class_customers;

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 16 --
##  Write a query to create a stored procedure that extracts all the details from the routes table where the traveled distance is more than 2000 miles.

delimiter //
create procedure GetLongRoutes()
begin
	select *
    from routes
    where distance_miles > 2000;
end //
delimiter ;

call GetLongRoutes();

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 17 --
##  Using GROUP BY, determine the total number of tickets purchased by each customer and the total price paid.

select 
	customer_id,
    sum(no_of_tickets) as total_ticket,
    sum(price_per_ticket) as total_amount_payed
from ticket_details
group by customer_id
order by customer_id;

-- ---------------------------------------------------------------------------------------------------------------------------------------- action 18 --
##  Calculate the average distance and average number of passengers per aircraft, considering only those routes with more than one departure date.

SELECT 
    AVG(distance_miles) AS average_distance,
    AVG(passenger_count) AS average_passengers_per_aircraft
FROM (                                       # subquery शुरू  (inner query)
    SELECT 
        r.aircraft_id,
        r.distance_miles,
        COUNT(p.customer_id) AS passenger_count
    FROM routes r
    JOIN passengers_on_flights p 
    ON r.route_id = p.route_id
    GROUP BY r.route_id, r.aircraft_id, r.distance_miles
    HAVING COUNT(DISTINCT p.travel_date) > 1        # HAVING → GROUP BY के बाद  filter करें (WHERE की तरह, लेकिन aggregate functions के साथ)।
) AS subquery;

# DISTINCT → केवल unique dates count की जाएगी , duplicate dates नहीं  



SELECT 
    r.aircraft_id,
    AVG(r.distance_miles) AS avg_distance,
    AVG(p.passenger_count) AS avg_passengers_per_aircraft
FROM routes r
JOIN (
    SELECT 
		route_id, 
        COUNT(DISTINCT travel_date) AS depart_dates_count, 
        COUNT(*) AS passenger_count
    FROM passengers_on_flights
    GROUP BY route_id, travel_date
) p ON r.route_id = p.route_id
WHERE p.depart_dates_count > 1
GROUP BY r.aircraft_id;





