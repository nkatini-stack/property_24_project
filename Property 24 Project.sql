
  ------- Display all properties in the database.
  Select * from [Property24].[dbo].[property_details]



  -------- Show only the CITY, PROVINCE, and PROPERTY_PRICE columns
  Select CITY, PROVINCE, PROPERTY_PRICE FROM [Property24].[dbo].[property_details]
   
   
   
   --------- List all distinct provinces in the table.
  Select Distinct Province from [Property24].[dbo].[property_details]



  --------- Find all properties located in Gauteng.
  Select * from [Property24].[dbo].[property_details] where PROVINCE = 'Gauteng'



  ----------- Show properties priced under R1,500,000.
  Select * from [Property24].[dbo].[property_details] where PROPERTY_PRICE < '1500000'



----------- List properties with more than 3 bedrooms.
Select * from [Property24].[dbo].[property_details] where BEDROOMS > '3'



--------- Find properties with parking for at least 2 cars.
SELECT * FROM Property24_Houses WHERE PARKING >= '2'



---------- Show properties where the monthly repayment is greater than R25,000
SELECT * FROM Property24_Houses WHERE Monthly_Repayment > '25000'



--------- Show all properties ordered by property price from highest to lowest.
SELECT * FROM Property24_Houses ORDER BY PROPERTY_PRICE DESC



-------- List properties ordered by floor size from smallest to largest.
SELECT * FROM Property24_Houses ORDER BY FLOOR_SIZE ASC



--------- Show Gauteng properties ordered by monthly repayment.
SELECT * FROM Property24_Houses WHERE PROVINCE = 'Gauteng' ORDER BY Monthly_Repayment Asc



-------- Find Western Cape properties priced below R3,000,000.
SELECT * FROM Property24_Houses WHERE PROVINCE = 'Western Cape' and PROPERTY_PRICE < '3000000'




-------- Show KwaZulu-Natal properties with 3 or more bedrooms
SELECT * FROM Property24_Houses WHERE PROVINCE = 'KwaZulu-Natal' and BEDROOMS >= '3'




-------- Find properties in Limpopo or Free State ordered by property price.
-- Select * FROM Property24_Houses WHERE PROVINCE in ('Limpopo', 'Free State') order by PROPERTY_PRICE desc
Select * FROM Property24_Houses WHERE PROVINCE ='Limpopo' OR PROVINCE = 'Free State' order by PROPERTY_PRICE desc



-------- Show the 10 most expensive properties
SELECT TOP 10 * FROM Property24_Houses order by PROPERTY_PRICE desc



------- Show the 5 cheapest properties
SELECT TOP 5 * FROM Property24_Houses order by PROPERTY_PRICE asc



-------- Show the top 10 properties with the largest floor size.
SELECT TOP 10 * FROM Property24_Houses order by FLOOR_SIZE desc



------ Which province appears to have the highest priced properties?
SELECT 
         PROVINCE,
         PROPERTY_PRICE
  FROM Property24_Houses
  ORDER BY PROPERTY_PRICE DESC;

  SELECT TOP 10 PROVINCE, PROPERTY_PRICE
FROM Property24_Houses
ORDER  BY (PROPERTY_PRICE) DESC





------- Which cities appear to have the most affordable housing?
Select top 10 Province, CITY, PROPERTY_PRICE from Property24_Houses ORDER BY PROPERTY_PRICE ASC


-------- What minimum income is typically required for properties priced above R4,000,000?
Select top 10 * from Property24_Houses where PROPERTY_PRICE > 4000000 order by Min_Gross_Monthly_Income asc;

SELECT TOP 1 PROVINCE
FROM Property24_Houses
ORDER  BY (PROPERTY_PRICE) DESC