use hefshinedb;

select case
  when Price >=10000 then "A"
  when Price >=5000 then "B"
  else 'c'
end as ABC from Product;

-- stored routin
-- user-defined function 

DELIMITER //
create function substraction(a int, b int, c int)
RETURNS int
DETERMINISTIC
BEGIN 
        return a-b-c;
END //

DELIMITER ;

select substraction(10,20,30);


DELIMITER //
create function SIMPLE_INTEREST (Amount int, Interest int, years Int)
RETURNS int
DETERMINISTIC
BEGIN 
        return( Amount*Interest*years)/100;
END //

DELIMITER ;
select SIMPLE_INTEREST(5000,10,2);


DELIMITER //
create function square(a int)
RETURNS int
DETERMINISTIC
BEGIN 
        return a*a;
END //

DELIMITER ;

select square(10);

-----
DELIMITER //
create function FULL_NAME(a varchar(15), b varchar(15))
RETURNS varchar(15)
DETERMINISTIC
BEGIN 
        return concat(a," ",b);
END //

DELIMITER ;

select FULL_NAME("Hello", "Python");


--- EVEN NUM
DELIMITER //
create function EVEN_NUM(NUM INT)
RETURNS BOOLEAN
DETERMINISTIC
BEGIN 
        return NUM % 2=0;
END //

DELIMITER ;

select EVEN_NUM(20);

--  4. UDF to get age from birthdate
 
 
DELIMITER //
CREATE FUNCTION getAge(dob DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, dob, CURDATE());
END //
DELIMITER ;

SELECT getAge('2003-16-08') AS Age;


-- 5. UDF to calculate simple interest
DELIMITER //
CREATE FUNCTION simpleInterest(p DECIMAL(10,2), r DECIMAL(5,2), t INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN (p * r * t) / 100;
END //
DELIMITER ;

SELECT simpleInterest(10000, 5, 2) AS SI;


-- 6. UDF to check if a string is palindrome
DELIMITER //
CREATE FUNCTION isPalindrome(str VARCHAR(15))
RETURNS VARCHAR(15)
DETERMINISTIC
BEGIN
    IF str = REVERSE(str) THEN
        RETURN 'Yes';
    ELSE
        RETURN 'No';
    END IF;
END //
DELIMITER ;

SELECT isPalindrome('madam');


-- 7. UDF to convert kilometers to miles
DELIMITER //
CREATE FUNCTION KmToMiles(km decimal(10,2))
RETURNS decimal(10,2)
DETERMINISTIC
BEGIN
    RETURN km * 0.621371;
END //
DELIMITER ;

SELECT kmToMiles(10) AS Miles;



-- 8. UDF to get first letter of a name (capitalized)
DELIMITER //
CREATE FUNCTION get_first_chr(name VARCHAR(50))
RETURNS CHAR(2)
DETERMINISTIC
BEGIN
    RETURN UPPER(LEFT(name, 2));
END //
DELIMITER ;

SELECT get_first_chr('prajakta');


-- 9. UDF to calculate factorial
DELIMITER //
CREATE FUNCTION factorial(n INT)
RETURNS BIGINT
DETERMINISTIC
BEGIN
    DECLARE fact int DEFAULT 1;
    DECLARE i INT DEFAULT 1 ;

    WHILE i <= n do
         set fact = fact * i;
		 set i = i + 1;
    END WHILE;

    RETURN fact;
END //
DELIMITER ;

SELECT factorial(5);


-- 10. UDF to mask a phone number (e.g., 1234567890 → ****7890)
DELIMITER //
CREATE FUNCTION mask_Phone_num(phone_no VARCHAR(50))
RETURNS VARCHAR(50)
DETERMINISTIC
BEGIN
    RETURN CONCAT(repeat('*',length(phone_no)-4), RIGHT(phone_no, 4));
    
END //
DELIMITER ;

SELECT mask_Phone_num('1234567890');

-- 11. UDF to get discount on price

DELIMITER //
CREATE FUNCTION discountPrice(price DECIMAL(10,2), discount INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN price - (price * discount / 100);
END //
DELIMITER ;

SELECT discountPrice(1000, 10) AS FinalPrice;




